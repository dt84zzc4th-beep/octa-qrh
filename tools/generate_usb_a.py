#!/usr/bin/env python3
"""Zero-secret USB-A Recovery Template Generator for octa-qrh (Pillar 5).

Creates a deterministic, FAT32/exFAT-friendly directory tree with bilingual
instructions, offline tool manifests, public-keys-only reminders, config schema
placeholders, boot media verification checklists, and SHA256SUMS.txt.

Never stores or bundles passwords, private keys, tokens, or binary executables.
"""

from __future__ import annotations

import argparse
import hashlib
import os
import re
import sys
from pathlib import Path

CHECKSUM_REL_PATH = "99_CHECKSUMS/SHA256SUMS.txt"

FORBIDDEN_SECRET_EXTENSIONS = {
    ".key",
    ".pem",
    ".p12",
    ".pfx",
    ".kdbx",
    ".agekey",
    ".ppk",
    ".jks",
}

FORBIDDEN_SECRET_PREFIXES = (
    "id_ed25519",
    "id_rsa",
    "id_ecdsa",
    "id_dsa",
    ".env",
    "recovery-code",
    "recovery_code",
    "seed-phrase",
    "seed_phrase",
)

# Dynamically constructed content secret patterns (blocks private keys & tokens
# while intentionally allowing offline private IPs inside a user's personal USB).
_PRIV_KEY_RE = re.compile(
    r"-----" + r"BEGIN " + r"(?:[A-Z0-9 ]+ )?" + r"PRIVATE KEY" + r"-----"
)
_TOKEN_RES = [
    ("gh_classic_token", re.compile(r"\b" + "gh" + "p_" + r"[A-Za-z0-9]{20,}\b")),
    ("gh_pat_token", re.compile(r"\b" + "github_" + "pat_" + r"[A-Za-z0-9_]{20,}\b")),
    ("aws_key", re.compile(r"\b" + "AK" + "IA" + r"[0-9A-Z]{16}\b")),
    ("api_sk_token", re.compile(r"\b" + "s" + "k-" + r"[A-Za-z0-9_-]{24,}\b")),
    ("slack_token", re.compile(r"\b" + "xo" + "xb-" + r"[0-9A-Za-z-]{20,}\b")),
]

MANDATORY_FILES_ANY = (
    "00_START_HERE/README_EN.txt",
    "00_START_HERE/README_CS.txt",
)


def _is_forbidden_secret_filename(rel_path: str, filename: str) -> str | None:
    lower_name = filename.lower()
    lower_rel = rel_path.lower()
    if lower_name.endswith(".pub"):
        # Reject suspicious double extensions like id_ed25519.key.pub or vault.kdbx.pub
        stem_suffix = Path(lower_name[:-4]).suffix
        if stem_suffix in FORBIDDEN_SECRET_EXTENSIONS:
            return f"suspicious double secret extension ({stem_suffix}.pub)"
        return None
    suffix = Path(lower_name).suffix
    if suffix in FORBIDDEN_SECRET_EXTENSIONS:
        return f"forbidden secret extension ({suffix})"
    for prefix in FORBIDDEN_SECRET_PREFIXES:
        if lower_name == prefix or lower_name.startswith(prefix):
            return f"forbidden secret filename prefix ({prefix})"
    if "private_key" in lower_rel or "private-key" in lower_rel:
        return "path indicates private key material"
    return None


def _scan_file_contents_for_secrets(path: Path) -> str | None:
    try:
        raw = path.read_bytes()
    except OSError:
        return None
    if b"\x00" in raw[:4096]:
        return None
    text = raw.decode("utf-8", errors="ignore")
    if _PRIV_KEY_RE.search(text):
        return "private key header detected in file content"
    for name, regex in _TOKEN_RES:
        if regex.search(text):
            return f"possible secret token ({name}) in file content"
    return None


def _safe_contained_path(base_dir: Path, rel_str: str) -> tuple[Path | None, str | None]:
    """Validate rel_str stays strictly inside base_dir without symlinks or traversal."""
    if not rel_str or "\x00" in rel_str:
        return None, "empty or null-containing path"
    if rel_str.startswith("/") or rel_str.startswith("\\"):
        return None, f"absolute path rejected ({rel_str})"
    if re.match(r"^[A-Za-z]:", rel_str):
        return None, f"drive-prefixed path rejected ({rel_str})"
    parts = Path(rel_str).parts
    if any(part in ("", ".", "..") for part in parts):
        return None, f"path traversal component rejected ({rel_str})"

    base_resolved = base_dir.resolve()
    candidate = base_dir / rel_str
    # Check every existing component for symlinks (do not follow symlinks).
    cur = base_dir
    for part in parts:
        cur = cur / part
        if cur.is_symlink():
            return None, f"symlink rejected ({rel_str})"
    resolved = candidate.resolve()
    try:
        resolved.relative_to(base_resolved)
    except ValueError:
        return None, f"path escapes target directory ({rel_str})"
    return candidate, None


def _sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as fh:
        for chunk in iter(lambda: fh.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def _build_files(lang: str, label: str) -> dict[str, str]:
    files: dict[str, str] = {}

    if lang in ("both", "en"):
        files["00_START_HERE/README_EN.txt"] = (
            f"=== {label} — ZERO-SECRET RECOVERY DRIVE ===\n\n"
            "PURPOSE\n"
            "-------\n"
            "This USB-A drive is a clean, offline, ZERO-SECRET companion to your\n"
            "printed octa-qrh binder. It holds PDF copies, public keys, sanitized\n"
            "inventory schemas, and checksum manifests only.\n\n"
            "STRICT RULE: ZERO SECRETS ON THIS DRIVE\n"
            "---------------------------------------\n"
            "NEVER store passwords, SSH/GPG/age private keys, KeePass databases\n"
            "(.kdbx), recovery codes, API tokens, or seed phrases on USB-A.\n"
            "Keep secrets solely in your offline encrypted vault / Break-Glass\n"
            "envelope / hardware security key (FIDO2).\n\n"
            "DIRECTORY LAYOUT\n"
            "----------------\n"
            "  00_START_HERE/       Instructions (EN / CS)\n"
            "  01_MANUALS_PDF/      Compiled Admin QRH, Book 0 & Break-Glass PDFs\n"
            "  02_OFFLINE_TOOLS/    Manifest of recommended open-source tools\n"
            "  03_PUBLIC_KEYS_ONLY/ Public SSH/GPG/age keys & public root CA\n"
            "  04_CONFIG_SCHEMAS/   Sanitized inventory & topology templates\n"
            "  05_BOOT_MEDIA_NOTES/ Rescue ISO verification checklist\n"
            "  99_CHECKSUMS/        Deterministic SHA256SUMS.txt manifest\n\n"
            "INTEGRITY CHECK & REFRESH\n"
            "-------------------------\n"
            "  Standalone check:   sha256sum -c 99_CHECKSUMS/SHA256SUMS.txt\n"
            "  From octa-qrh repo: python3 tools/generate_usb_a.py --output /path/to/usb --verify\n"
            "  After adding PDFs:  python3 tools/generate_usb_a.py --output /path/to/usb --refresh\n"
        )

    if lang in ("both", "cs"):
        files["00_START_HERE/README_CS.txt"] = (
            f"=== {label} — OBNOVOVACÍ USB-A BEZ TAJEMSTVÍ ===\n\n"
            "ÚČEL\n"
            "----\n"
            "Tento USB-A disk je čistý offline doplněk k tištěnému pořadači\n"
            "octa-qrh. Obsahuje výhradně PDF příručky, veřejné klíče,\n"
            "sanitizované šablony inventáře a kontrolní součty.\n\n"
            "PŘÍSNÉ PRAVIDLO: NULA TAJEMSTVÍ NA TOMTO DISKU\n"
            "----------------------------------------------\n"
            "NIKDY sem neukládejte hesla, privátní SSH/GPG/age klíče, databáze\n"
            "KeePass (.kdbx), záložní kódy, API tokeny ani seed fráze.\n"
            "Tajemství patří výhradně do offline šifrovaného trezoru,\n"
            "zapečetěné Break-Glass obálky nebo na HW klíč (FIDO2).\n\n"
            "STRUKTURA ADRESÁŘŮ\n"
            "------------------\n"
            "  00_START_HERE/       Instrukce (EN / CS)\n"
            "  01_MANUALS_PDF/      Zkompilovaná PDF (Admin QRH, Kniha 0, Break-Glass)\n"
            "  02_OFFLINE_TOOLS/    Seznam doporučených open-source nástrojů\n"
            "  03_PUBLIC_KEYS_ONLY/ Pouze veřejné SSH/GPG/age klíče a Root CA\n"
            "  04_CONFIG_SCHEMAS/   Sanitizované šablony topologie a inventáře\n"
            "  05_BOOT_MEDIA_NOTES/ Kontrolní seznam pro ověření ISO obrazů\n"
            "  99_CHECKSUMS/        Deterministický manifest SHA256SUMS.txt\n\n"
            "KONTROLA INTEGRITY A OBNOVA SOUČTŮ\n"
            "----------------------------------\n"
            "  Samostatná kontrola: sha256sum -c 99_CHECKSUMS/SHA256SUMS.txt\n"
            "  Z repa octa-qrh:     python3 tools/generate_usb_a.py --output /cesta/k/usb --verify\n"
            "  Po přidání PDF:      python3 tools/generate_usb_a.py --output /cesta/k/usb --refresh\n"
        )

    files["01_MANUALS_PDF/.keep"] = (
        "Place compiled PDF copies here (octa-qrh-admin-*.pdf, octa-qrh-family-*.pdf).\n"
        "Run `python3 tools/generate_usb_a.py --output /path/to/usb --refresh` from the\n"
        "octa-qrh repo after adding files to update 99_CHECKSUMS/SHA256SUMS.txt.\n"
    )

    files["02_OFFLINE_TOOLS/TOOLS_MANIFEST.txt"] = (
        "OFFLINE OPEN-SOURCE RECOVERY TOOLS MANIFEST (NO BINARIES BUNDLED)\n"
        "==================================================================\n\n"
        "Download directly from official upstream projects, verify upstream\n"
        "signatures/checksums, and record verified versions locally:\n\n"
        "1. Password Vault Viewer\n"
        "   - KeePassXC (portable) — https://keepassxc.org/\n"
        "2. File Encryption / Decryption\n"
        "   - age — https://github.com/FiloSottile/age\n"
        "   - VeraCrypt — https://veracrypt.fr/\n"
        "3. SSH / Serial Console\n"
        "   - OpenSSH / PuTTY — https://www.openssh.com/\n"
        "   - picocom / minicom / screen (serial recovery)\n"
        "4. Network Diagnostics\n"
        "   - nmap / Wireshark / mtr / dig / drill\n"
        "5. Bootable Media Writers\n"
        "   - Ventoy — https://www.ventoy.net/\n"
        "   - balenaEtcher — https://etcher.balena.io/\n"
        "6. Live Rescue Linux\n"
        "   - Debian Live / SystemRescue / NixOS minimal ISO\n"
    )

    files["03_PUBLIC_KEYS_ONLY/PUBLIC_KEYS_README.txt"] = (
        "PUBLIC KEYS ONLY — DO NOT STORE PRIVATE KEYS HERE\n"
        "=================================================\n\n"
        "Allowed files:\n"
        "  - *.pub  (SSH / age public keys)\n"
        "  - *.crt / root-ca-public.crt  (public internal TLS Root CA)\n"
        "  - gpg-public-key.asc  (exported public key only)\n\n"
        "Forbidden files:\n"
        "  - Private keys (id_ed25519, id_rsa, *.key, *.pem with private material)\n"
        "  - Encrypted vaults (*.kdbx) or plain-text secret dumps\n"
    )

    files["04_CONFIG_SCHEMAS/INVENTORY_TEMPLATE.toml"] = (
        "# Sanitized Homelab Recovery Inventory Template (RFC 5737 examples only)\n"
        "# Fill a local offline copy; never commit real details to public Git.\n\n"
        "[meta]\n"
        'site_alias = "HOME-LAB-PRIMARY"\n'
        'last_verified = "YYYY-MM-DD"\n'
        'admin_contact = "admin@lab.example"\n\n'
        "[network_example]\n"
        'wan_router_ip = "192.0.2.1"\n'
        'core_switch_ip = "192.0.2.2"\n'
        'primary_dns_ip = "198.51.100.53"\n'
        'secondary_dns_ip = "203.0.113.53"\n'
        'management_domain = "lab.example"\n\n'
        "[backups_3_2_1]\n"
        'tier_1_local = "NAS / Dedicated backup host"\n'
        'tier_2_secondary = "Offline external HDD (disconnected)"\n'
        'tier_3_offsite = "Encrypted offsite cloud bucket / remote peer"\n'
        'restore_drill_interval = "Quarterly"\n'
    )

    files["04_CONFIG_SCHEMAS/TOPOLOGY_NOTES.txt"] = (
        "Sanitized Topology & Port-Map Worksheet\n"
        "=======================================\n\n"
        "  [ISP / Modem] ---> [Router / Firewall: 192.0.2.1]\n"
        "                           |\n"
        "                     [Core Switch]\n"
        "                    /      |      \\\n"
        "             [Mgmt VLAN] [LAN] [IoT / Guest]\n"
        "                  |\n"
        "        [Hypervisor / NAS / Backup Host]\n\n"
        "Record physical cable colors, patch panel ports, and UPS outlets here.\n"
    )

    files["05_BOOT_MEDIA_NOTES/RESCUE_ISO_CHECKLIST.txt"] = (
        "LIVE RESCUE MEDIA VERIFICATION CHECKLIST\n"
        "========================================\n\n"
        "[ ] Download ISO only from official project HTTPS URL\n"
        "[ ] Verify detached GPG signature or signed SHA256SUMS file\n"
        "[ ] Record ISO filename, version, release date, and SHA-256 hash below\n"
        "[ ] Test boot on spare hardware at least once a year\n"
        "[ ] Confirm Secure Boot setting / BIOS boot menu key for target hosts\n\n"
        "Recorded Media:\n"
        "  ISO Name:   ________________________________________\n"
        "  Version:    ________________________________________\n"
        "  SHA-256:    ________________________________________\n"
        "  Verified:   YYYY-MM-DD by __________________________\n"
    )

    return files


def _scan_directory_for_secrets_and_symlinks(target_dir: Path) -> tuple[list[str], list[str]]:
    """Return (errors, sorted_relative_files) for target_dir."""
    errors: list[str] = []
    regular_files: list[str] = []

    for dirpath, dirnames, filenames in os.walk(target_dir, followlinks=False):
        cur_dir = Path(dirpath)
        kept_dirs: list[str] = []
        for dname in sorted(dirnames):
            dpath = cur_dir / dname
            drel = dpath.relative_to(target_dir).as_posix()
            if dpath.is_symlink():
                errors.append(f"SYMLINK DIRECTORY rejected: {drel}")
                continue
            kept_dirs.append(dname)
        dirnames[:] = kept_dirs

        for name in sorted(filenames):
            full = cur_dir / name
            rel = full.relative_to(target_dir).as_posix()
            if full.is_symlink():
                errors.append(f"SYMLINK FILE rejected: {rel}")
                continue
            secret_reason = _is_forbidden_secret_filename(rel, name)
            if secret_reason:
                errors.append(f"SECRET DETECTED: {rel} ({secret_reason})")
            content_issue = _scan_file_contents_for_secrets(full)
            if content_issue:
                errors.append(f"SECRET DETECTED: {rel} ({content_issue})")
            if rel != CHECKSUM_REL_PATH:
                regular_files.append(rel)

    return errors, sorted(regular_files)


def generate_usb_a(
    output_dir: Path, lang: str = "both", label: str = "OCTA-QRH-USB-A", force: bool = False
) -> list[str]:
    if output_dir.is_symlink():
        raise ValueError(f"Output directory must not be a symlink: {output_dir}")
    if output_dir.exists() and any(output_dir.iterdir()) and not force:
        raise FileExistsError(
            f"Output directory is not empty: {output_dir} (use --force to overwrite)"
        )

    output_dir.mkdir(parents=True, exist_ok=True)
    files = _build_files(lang=lang, label=label)

    # Pre-validate all target paths before mutating any file on disk.
    for rel_path in sorted(files.keys()):
        _, err = _safe_contained_path(output_dir, rel_path)
        if err:
            raise ValueError(f"Unsafe destination path: {err}")
    _, cerr = _safe_contained_path(output_dir, CHECKSUM_REL_PATH)
    if cerr:
        raise ValueError(f"Unsafe checksum path: {cerr}")

    for rel_path, content in sorted(files.items()):
        dest = output_dir / rel_path
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(content, encoding="utf-8", newline="\n")

    refresh_checksums(output_dir)
    return sorted(files.keys())


def refresh_checksums(target_dir: Path) -> int:
    """Recompute 99_CHECKSUMS/SHA256SUMS.txt across all clean files in target_dir."""
    if not target_dir.is_dir() or target_dir.is_symlink():
        raise ValueError(f"Target directory is invalid or a symlink: {target_dir}")

    errors, regular_files = _scan_directory_for_secrets_and_symlinks(target_dir)
    if errors:
        raise ValueError("Refusing to refresh checksums due to security violations:\n  - " + "\n  - ".join(errors))
    if not regular_files:
        raise ValueError(f"No files found to checksum in {target_dir}")

    checksum_path, cerr = _safe_contained_path(target_dir, CHECKSUM_REL_PATH)
    if cerr or checksum_path is None:
        raise ValueError(f"Unsafe checksum destination: {cerr}")

    checksum_lines = [f"{_sha256_file(target_dir / rel)}  {rel}" for rel in regular_files]
    checksum_path.parent.mkdir(parents=True, exist_ok=True)
    checksum_path.write_text("\n".join(checksum_lines) + "\n", encoding="utf-8", newline="\n")
    return len(regular_files)


def verify_usb_a(target_dir: Path) -> list[str]:
    errors: list[str] = []
    if not target_dir.is_dir() or target_dir.is_symlink():
        return [f"Target directory does not exist or is a symlink: {target_dir}"]

    checksum_file, cerr = _safe_contained_path(target_dir, CHECKSUM_REL_PATH)
    if cerr or checksum_file is None:
        return [f"Unsafe checksum manifest path: {cerr}"]
    if not checksum_file.is_file():
        return [f"Missing checksum manifest: {CHECKSUM_REL_PATH}"]

    scan_errors, actual_list = _scan_directory_for_secrets_and_symlinks(target_dir)
    errors.extend(scan_errors)
    actual_files = set(actual_list)

    expected: dict[str, str] = {}
    for lineno, raw in enumerate(
        checksum_file.read_text(encoding="utf-8").splitlines(), start=1
    ):
        line = raw.strip()
        if not line:
            continue
        parts = line.split("  ", 1)
        if len(parts) != 2 or not re.fullmatch(r"[0-9a-fA-F]{64}", parts[0]):
            errors.append(f"Malformed checksum line {lineno}: {raw}")
            continue
        digest, rel = parts[0].lower(), parts[1]
        _, perr = _safe_contained_path(target_dir, rel)
        if perr:
            errors.append(f"UNSAFE manifest entry line {lineno}: {perr}")
            continue
        if rel in expected:
            errors.append(f"DUPLICATE manifest entry line {lineno}: {rel}")
            continue
        expected[rel] = digest

    if not expected:
        errors.append("EMPTY checksum manifest: no files listed")
        return errors

    if not any(req in expected for req in MANDATORY_FILES_ANY):
        errors.append("MISSING mandatory start README (README_EN.txt or README_CS.txt) in manifest")

    for rel, expected_hash in sorted(expected.items()):
        path, perr = _safe_contained_path(target_dir, rel)
        if perr or path is None:
            continue
        if not path.is_file():
            errors.append(f"MISSING file listed in checksums: {rel}")
            continue
        actual_hash = _sha256_file(path)
        if actual_hash != expected_hash:
            errors.append(
                f"HASH MISMATCH: {rel} (expected {expected_hash[:12]}..., got {actual_hash[:12]}...)"
            )

    for rel in sorted(actual_files - set(expected.keys())):
        errors.append(f"UNTRACKED file not in checksums: {rel}")

    return errors


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Generate, refresh, or verify a zero-secret octa-qrh USB-A recovery template."
    )
    parser.add_argument(
        "--output",
        required=True,
        help="Target directory for generation, refresh, or verification.",
    )
    parser.add_argument(
        "--lang",
        choices=("both", "en", "cs"),
        default="both",
        help="Language templates to generate (default: both).",
    )
    parser.add_argument(
        "--label",
        default="OCTA-QRH-USB-A",
        help="Human-readable drive label used inside README headers.",
    )
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument(
        "--verify",
        action="store_true",
        help="Verify SHA256SUMS.txt integrity and check for secrets/symlinks/traversal.",
    )
    mode.add_argument(
        "--refresh",
        action="store_true",
        help="Re-hash all clean files in target dir (after adding PDFs or *.pub keys).",
    )
    parser.add_argument(
        "--force",
        action="store_true",
        help="Allow writing into an existing non-empty output directory.",
    )
    args = parser.parse_args(argv)

    target = Path(args.output)
    if args.verify:
        errors = verify_usb_a(target)
        if errors:
            print(f"USB-A VERIFY FAILED ({len(errors)} issue(s)):")
            for err in errors:
                print(f"  - {err}")
            return 1
        print(f"USB-A VERIFY OK: checksums valid and zero secrets detected in {target}")
        return 0

    if args.refresh:
        try:
            count = refresh_checksums(target)
        except ValueError as exc:
            print(f"ERROR: {exc}", file=sys.stderr)
            return 1
        print(f"USB-A CHECKSUMS REFRESHED: {count} files hashed into {CHECKSUM_REL_PATH}")
        return 0

    try:
        written = generate_usb_a(
            output_dir=target, lang=args.lang, label=args.label, force=args.force
        )
    except (FileExistsError, ValueError) as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        return 1

    print(
        f"USB-A TEMPLATE GENERATED: {len(written)} files + {CHECKSUM_REL_PATH} in {target}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
