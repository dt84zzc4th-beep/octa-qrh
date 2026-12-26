"""Unit tests for octa-qrh tools (opsec_guard.py, generate_usb_a.py, and STLs)."""

from __future__ import annotations

import importlib.util
import struct
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def _load_module(name: str, rel_path: str):
    spec = importlib.util.spec_from_file_location(name, ROOT / rel_path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


opsec_guard = _load_module("opsec_guard", "tools/opsec_guard.py")
generate_usb_a = _load_module("generate_usb_a", "tools/generate_usb_a.py")


def _parse_stl_stats(path: Path) -> tuple[int, tuple[float, float, float]]:
    """Parse either ASCII or binary STL and return (triangle_count, (dx, dy, dz))."""
    data = path.read_bytes()
    if len(data) >= 84:
        tri_count = struct.unpack_from("<I", data, 80)[0]
        if 84 + tri_count * 50 == len(data) and tri_count > 0:
            xs: list[float] = []
            ys: list[float] = []
            zs: list[float] = []
            for i in range(tri_count):
                off = 84 + i * 50 + 12
                for v in range(3):
                    x, y, z = struct.unpack_from("<fff", data, off + v * 12)
                    xs.append(x)
                    ys.append(y)
                    zs.append(z)
            return tri_count, (max(xs) - min(xs), max(ys) - min(ys), max(zs) - min(zs))

    text = data.decode("utf-8")
    xs, ys, zs = [], [], []
    tri_count = 0
    for line in text.splitlines():
        s = line.strip()
        if s.startswith("facet normal"):
            tri_count += 1
        elif s.startswith("vertex "):
            _, x, y, z = s.split()
            xs.append(float(x))
            ys.append(float(y))
            zs.append(float(z))
    if not xs or tri_count == 0:
        raise ValueError(f"Invalid or empty STL: {path}")
    return tri_count, (max(xs) - min(xs), max(ys) - min(ys), max(zs) - min(zs))


class TestOpsecGuard(unittest.TestCase):
    def test_clean_rfc5737_and_allowed_emails_pass(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            sample = Path(tmp) / "clean.md"
            sample.write_text(
                "\n".join(
                    [
                        "Router: 192.0.2.1",
                        "DNS: 198.51.100.53 and 203.0.113.53",
                        "Version: 1.10.2.3",
                        "Contact: admin@lab.example",
                        "Author: 12345+octa@users.noreply.github.com",
                        "Test mail: nobody@example.invalid",
                        "Style: Octagonal Sci-Fi / Aviation-Inspired QRH",
                    ]
                )
                + "\n",
                encoding="utf-8",
            )
            findings = opsec_guard.scan_path(Path(tmp))
            self.assertEqual(findings, [])

    def test_private_ipv4_detected(self) -> None:
        ip_192 = ".".join(["192", "168", "1", "10"])
        ip_10 = ".".join(["10", "0", "0", "5"])
        ip_172 = ".".join(["172", "20", "3", "4"])
        ip_cgnat = ".".join(["100", "64", "1", "2"])
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp) / "leak.txt"
            p.write_text(
                f"a={ip_192}\nb={ip_10}\nc={ip_172}\nd={ip_cgnat}\n",
                encoding="utf-8",
            )
            findings = opsec_guard.scan_path(Path(tmp))
            self.assertEqual(len(findings), 4)
            self.assertTrue(all("private_ipv4" in str(f["rule"]) for f in findings))

    def test_private_key_header_detected(self) -> None:
        header = "-----" + "BEGIN OPENSSH " + "PRIVATE KEY" + "-----"
        with tempfile.TemporaryDirectory() as tmp:
            (Path(tmp) / "oops.txt").write_text(header + "\n", encoding="utf-8")
            findings = opsec_guard.scan_path(Path(tmp))
            rules = [f["rule"] for f in findings]
            self.assertIn("private_key_header", rules)

    def test_real_email_detected(self) -> None:
        fake_real_email = "user" + "@" + "real-domain-test" + ".cz"
        with tempfile.TemporaryDirectory() as tmp:
            (Path(tmp) / "mail.txt").write_text(fake_real_email + "\n", encoding="utf-8")
            findings = opsec_guard.scan_path(Path(tmp))
            rules = [f["rule"] for f in findings]
            self.assertIn("real_email_address", rules)

    def test_trademark_detected(self) -> None:
        term = "Battle" + "star"
        with tempfile.TemporaryDirectory() as tmp:
            (Path(tmp) / "title.md").write_text(f"# {term} QRH\n", encoding="utf-8")
            findings = opsec_guard.scan_path(Path(tmp))
            rules = [f["rule"] for f in findings]
            self.assertIn("forbidden_trademark", rules)

    def test_extra_denylist_detected(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp) / "repo"
            root.mkdir()
            (root / "note.txt").write_text("my-secret-host\n", encoding="utf-8")
            deny = Path(tmp) / "deny.txt"
            deny.write_text("# comment\nmy-secret-host\n", encoding="utf-8")
            findings = opsec_guard.scan_path(root, extra_denylist=deny)
            self.assertEqual(len(findings), 1)
            self.assertEqual(findings[0]["rule"], "extra_denylist")


class TestGenerateUsbA(unittest.TestCase):
    def test_generate_and_verify_passes(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "usb"
            written = generate_usb_a.generate_usb_a(out, lang="both", label="TEST-USB")
            self.assertGreater(len(written), 5)
            self.assertTrue((out / "00_START_HERE/README_EN.txt").is_file())
            self.assertTrue((out / "00_START_HERE/README_CS.txt").is_file())
            self.assertTrue((out / "99_CHECKSUMS/SHA256SUMS.txt").is_file())
            self.assertEqual(generate_usb_a.verify_usb_a(out), [])

    def test_verify_detects_tampering(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "usb"
            generate_usb_a.generate_usb_a(out, lang="en")
            readme = out / "00_START_HERE/README_EN.txt"
            readme.write_text(readme.read_text(encoding="utf-8") + "TAMPER\n", encoding="utf-8")
            errors = generate_usb_a.verify_usb_a(out)
            self.assertTrue(any("HASH MISMATCH" in e for e in errors))

    def test_verify_detects_forbidden_secret_files(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "usb"
            generate_usb_a.generate_usb_a(out, lang="en")
            (out / "03_PUBLIC_KEYS_ONLY/id_ed25519").write_text("dummy\n", encoding="utf-8")
            (out / "03_PUBLIC_KEYS_ONLY/vault.kdbx").write_text("dummy\n", encoding="utf-8")
            errors = generate_usb_a.verify_usb_a(out)
            self.assertTrue(any("id_ed25519" in e and "SECRET DETECTED" in e for e in errors))
            self.assertTrue(any("vault.kdbx" in e and "SECRET DETECTED" in e for e in errors))

    def test_public_key_extension_allowed_if_checksummed_only(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "usb"
            generate_usb_a.generate_usb_a(out, lang="en")
            (out / "03_PUBLIC_KEYS_ONLY/id_ed25519.pub").write_text("ssh-ed25519 AAAA\n", encoding="utf-8")
            errors = generate_usb_a.verify_usb_a(out)
            self.assertFalse(any("SECRET DETECTED" in e for e in errors))
            self.assertTrue(any("UNTRACKED" in e for e in errors))

    def test_refresh_checksums_after_adding_clean_file(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "usb"
            generate_usb_a.generate_usb_a(out, lang="en")
            (out / "03_PUBLIC_KEYS_ONLY/id_ed25519.pub").write_text("ssh-ed25519 AAAA\n", encoding="utf-8")
            count = generate_usb_a.refresh_checksums(out)
            self.assertGreater(count, 5)
            self.assertEqual(generate_usb_a.verify_usb_a(out), [])

    def test_verify_rejects_empty_manifest_and_traversal_and_symlinks(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "usb"
            outside = Path(tmp) / "outside.txt"
            outside.write_text("outside\n", encoding="utf-8")
            generate_usb_a.generate_usb_a(out, lang="en")

            manifest = out / "99_CHECKSUMS/SHA256SUMS.txt"
            manifest.write_text("", encoding="utf-8")
            self.assertTrue(any("EMPTY" in e for e in generate_usb_a.verify_usb_a(out)))

            dummy_hash = "0" * 64
            manifest.write_text(
                f"{dummy_hash}  ../outside.txt\n"
                f"{dummy_hash}  00_START_HERE/README_EN.txt\n"
                f"{dummy_hash}  00_START_HERE/README_EN.txt\n",
                encoding="utf-8",
            )
            errors = generate_usb_a.verify_usb_a(out)
            self.assertTrue(any("UNSAFE manifest entry" in e for e in errors))
            self.assertTrue(any("DUPLICATE manifest entry" in e for e in errors))

            (out / "03_PUBLIC_KEYS_ONLY/escape.txt").symlink_to(outside)
            self.assertTrue(any("SYMLINK" in e for e in generate_usb_a.verify_usb_a(out)))

    def test_verify_detects_secret_content_and_double_pub_extension(self) -> None:
        priv_header = "-----" + "BEGIN RSA " + "PRIVATE KEY" + "-----"
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "usb"
            generate_usb_a.generate_usb_a(out, lang="en")
            (out / "04_CONFIG_SCHEMAS/note.txt").write_text(priv_header + "\n", encoding="utf-8")
            (out / "03_PUBLIC_KEYS_ONLY/id_ed25519.key.pub").write_text("fake\n", encoding="utf-8")
            errors = generate_usb_a.verify_usb_a(out)
            self.assertTrue(any("private key header" in e for e in errors))
            self.assertTrue(any("double secret extension" in e for e in errors))


class TestHardwareStl(unittest.TestCase):
    EXPECTED_STLS = (
        "01_corner_cut_jig.stl",
        "02_spine_plate_smooth.stl",
        "03_spine_plate_armored.stl",
        "04_wall_mount_holster.stl",
        "05_security_key_caddy.stl",
        "06_lamination_template.stl",
    )

    def test_all_stl_meshes_exist_and_have_valid_dimensions(self) -> None:
        stl_dir = ROOT / "hardware-3d" / "stl"
        for name in self.EXPECTED_STLS:
            path = stl_dir / name
            self.assertTrue(path.is_file(), f"Missing STL mesh: {path}")
            self.assertGreater(path.stat().st_size, 1000, f"STL too small: {path}")
            tris, (dx, dy, dz) = _parse_stl_stats(path)
            self.assertGreater(tris, 10, f"Too few triangles in {name}: {tris}")
            dims_sorted = sorted((dx, dy, dz))
            self.assertGreater(dims_sorted[0], 2.0, f"Thickness too small in {name}: {dims_sorted}")
            self.assertGreater(dims_sorted[1], 15.0, f"Width too small in {name}: {dims_sorted}")
            self.assertGreater(dims_sorted[2], 60.0, f"Length too small in {name}: {dims_sorted}")


if __name__ == "__main__":
    unittest.main()
