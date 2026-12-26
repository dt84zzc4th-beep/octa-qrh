#!/usr/bin/env python3
"""Clean-room OPSEC & trademark guard for octa-qrh.

Zero-dependency scanner using Python 3 standard library only.
Scans workspace text files for:
  - Private IPv4 ranges (RFC 1918) and shared address space (RFC 6598)
  - Private key headers and common API/cloud token prefixes
  - Non-documentation email addresses
  - Forbidden commercial franchise trademark terms
  - Optional extra deny-list entries kept outside the repository
"""

from __future__ import annotations

import argparse
import ipaddress
import json
import os
import re
import sys
from pathlib import Path
from typing import Iterable

SKIP_DIRS = {
    ".git",
    "dist",
    "build",
    "out",
    "tmp",
    "__pycache__",
    ".venv",
    "venv",
    ".pytest_cache",
}

BINARY_EXTENSIONS = {
    ".png",
    ".jpg",
    ".jpeg",
    ".gif",
    ".webp",
    ".ico",
    ".pdf",
    ".stl",
    ".3mf",
    ".zip",
    ".tar",
    ".gz",
    ".woff",
    ".woff2",
    ".ttf",
    ".otf",
}

ALLOWED_EMAIL_DOMAINS = (
    "example.com",
    "example.org",
    "example.net",
    "example.invalid",
    "lab.example",
    "users.noreply.github.com",
)

# Dynamically constructed patterns so this script never triggers on itself.
_PRIV_KEY_RE = re.compile(
    r"-----" + r"BEGIN " + r"(?:[A-Z0-9 ]+ )?" + r"PRIVATE KEY" + r"-----"
)

_TOKEN_PATTERNS = [
    ("token_gh_classic", re.compile(r"\b" + "gh" + "p_" + r"[A-Za-z0-9]{20,}\b")),
    ("token_gh_pat", re.compile(r"\b" + "github_" + "pat_" + r"[A-Za-z0-9_]{20,}\b")),
    ("token_aws", re.compile(r"\b" + "AK" + "IA" + r"[0-9A-Z]{16}\b")),
    ("token_openai_like", re.compile(r"\b" + "s" + "k-" + r"[A-Za-z0-9_-]{24,}\b")),
    ("token_slack", re.compile(r"\b" + "xo" + "xb-" + r"[0-9A-Za-z-]{20,}\b")),
]

# Dynamic trademark terms (never stored as contiguous literals).
_TRADEMARK_TERMS = [
    "battle" + "star",
    "galac" + "tica",
    "cy" + "lon",
]
_TRADEMARK_RE = re.compile(
    r"\b(?:" + "|".join(re.escape(t) for t in _TRADEMARK_TERMS) + r")\b",
    re.IGNORECASE,
)

# Candidate IPv4 tokens not embedded inside longer dotted version strings.
_IPV4_RE = re.compile(r"(?<![0-9.])(\d{1,3}(?:\.\d{1,3}){3})(?![0-9.])")

# Email pattern requiring at least one dot in domain part.
_EMAIL_RE = re.compile(
    r"(?<![A-Za-z0-9._%+-])([A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,})(?![A-Za-z0-9._%+-])"
)

# RFC 1918 & RFC 6598 networks constructed programmatically.
_PRIVATE_NETS = [
    ipaddress.ip_network(f"{10}.{0}.{0}.{0}/8"),
    ipaddress.ip_network(f"{172}.{16}.{0}.{0}/12"),
    ipaddress.ip_network(f"{192}.{168}.{0}.{0}/16"),
    ipaddress.ip_network(f"{100}.{64}.{0}.{0}/10"),
]


def _is_forbidden_ip(candidate: str) -> str | None:
    try:
        addr = ipaddress.ip_address(candidate)
    except ValueError:
        return None
    if not isinstance(addr, ipaddress.IPv4Address):
        return None
    for net in _PRIVATE_NETS:
        if addr in net:
            return f"private_ipv4 ({net.with_prefixlen})"
    return None


def _is_allowed_email(email: str) -> bool:
    lower = email.lower()
    if "@" not in lower:
        return True
    domain = lower.rsplit("@", 1)[1]
    return any(domain == d or domain.endswith("." + d) for d in ALLOWED_EMAIL_DOMAINS)


def _load_extra_denylist(path: Path | None) -> list[re.Pattern[str]]:
    if path is None:
        return []
    if not path.is_file():
        raise FileNotFoundError(f"Extra denylist file not found: {path}")
    patterns: list[re.Pattern[str]] = []
    for raw in path.read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        patterns.append(re.compile(re.escape(line), re.IGNORECASE))
    return patterns


def _iter_files(root: Path) -> Iterable[Path]:
    if root.is_file():
        yield root
        return
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames[:] = sorted(d for d in dirnames if d not in SKIP_DIRS)
        for name in sorted(filenames):
            p = Path(dirpath) / name
            if p.suffix.lower() in BINARY_EXTENSIONS:
                continue
            yield p


def _read_text_if_valid(path: Path) -> str | None:
    try:
        data = path.read_bytes()
    except OSError:
        return None
    if b"\x00" in data[:4096]:
        return None
    try:
        return data.decode("utf-8")
    except UnicodeDecodeError:
        return None


def scan_path(
    target: Path, extra_denylist: Path | None = None
) -> list[dict[str, object]]:
    extra_patterns = _load_extra_denylist(extra_denylist)
    findings: list[dict[str, object]] = []
    base = target if target.is_dir() else target.parent

    for file_path in _iter_files(target):
        content = _read_text_if_valid(file_path)
        if content is None:
            continue
        try:
            rel = file_path.relative_to(base).as_posix()
        except ValueError:
            rel = str(file_path)

        for lineno, line in enumerate(content.splitlines(), start=1):
            for match in _IPV4_RE.finditer(line):
                ip_str = match.group(1)
                rule = _is_forbidden_ip(ip_str)
                if rule:
                    findings.append(
                        {
                            "file": rel,
                            "line": lineno,
                            "rule": rule,
                            "match": ip_str,
                        }
                    )

            if _PRIV_KEY_RE.search(line):
                findings.append(
                    {
                        "file": rel,
                        "line": lineno,
                        "rule": "private_key_header",
                        "match": "[REDACTED_PRIVATE_KEY_HEADER]",
                    }
                )

            for rule_name, regex in _TOKEN_PATTERNS:
                m = regex.search(line)
                if m:
                    token = m.group(0)
                    redacted = f"{token[:6]}...{token[-3:]}"
                    findings.append(
                        {
                            "file": rel,
                            "line": lineno,
                            "rule": rule_name,
                            "match": redacted,
                        }
                    )

            for match in _EMAIL_RE.finditer(line):
                email = match.group(1)
                if not _is_allowed_email(email):
                    findings.append(
                        {
                            "file": rel,
                            "line": lineno,
                            "rule": "real_email_address",
                            "match": email,
                        }
                    )

            tm = _TRADEMARK_RE.search(line)
            if tm:
                findings.append(
                    {
                        "file": rel,
                        "line": lineno,
                        "rule": "forbidden_trademark",
                        "match": tm.group(0),
                    }
                )

            for pat in extra_patterns:
                em = pat.search(line)
                if em:
                    findings.append(
                        {
                            "file": rel,
                            "line": lineno,
                            "rule": "extra_denylist",
                            "match": "[MATCHED_DENYLIST_TERM]",
                        }
                    )

    return findings


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Scan files for clean-room OPSEC violations and trademarks."
    )
    parser.add_argument(
        "path",
        nargs="?",
        default=".",
        help="File or directory to scan (default: current directory).",
    )
    parser.add_argument(
        "--extra-denylist",
        default=os.environ.get("OPSEC_EXTRA_DENYLIST"),
        help="Optional path to an external plain-text denylist file.",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Emit findings as JSON.",
    )
    args = parser.parse_args(argv)

    target = Path(args.path)
    if not target.exists():
        print(f"ERROR: target path does not exist: {target}", file=sys.stderr)
        return 2

    denylist_path = Path(args.extra_denylist) if args.extra_denylist else None
    try:
        findings = scan_path(target, extra_denylist=denylist_path)
    except FileNotFoundError as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        return 2

    if args.json:
        print(json.dumps({"ok": len(findings) == 0, "findings": findings}, indent=2))
    elif findings:
        print(f"OPSEC GUARD FAILED: {len(findings)} finding(s) detected:")
        for item in findings:
            print(
                f"  - {item['file']}:{item['line']} [{item['rule']}] {item['match']}"
            )
    else:
        print(f"OPSEC GUARD OK: 0 findings in {target}")

    return 0 if not findings else 1


if __name__ == "__main__":
    raise SystemExit(main())
