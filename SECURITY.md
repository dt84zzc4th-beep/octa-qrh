# Security & Clean-Room Policy

## Zero-Secret Repository Policy

`octa-qrh` is a strictly public, hardware/software-agnostic reference project.
No real secrets, credentials, personal data, or live infrastructure details
belong in this repository, its issues, or its pull requests.

Never commit or post:
- Passwords, API tokens, recovery codes, SSH/GPG/age private keys, or seed phrases
- Real personal email addresses, phone numbers, home addresses, or family names
- Private RFC 1918 or RFC 6598 IP addresses, real internal hostnames, or live domains
- Serial numbers, MAC addresses, or backup encryption metadata

All examples in this repository MUST use RFC 5737 documentation IPv4 ranges
(`192.0.2.0/24`, `198.51.100.0/24`, `203.0.113.0/24`) and reserved documentation
domains (`.example`, `.invalid`).

## Reporting a Vulnerability or Accidental Data Leak

If you discover a security flaw in the tooling/scripts (for example, a bug in
`tools/opsec_guard.py` or `tools/generate_usb_a.py`) or spot accidentally
committed sensitive information:

1. **Do NOT open a public issue** with exploitable details or leaked values.
2. Open a private report via **GitHub Security Advisories**:
   <https://github.com/dt84zzc4th-beep/octa-qrh/security/advisories/new>
3. Include the affected file/path, reproduction steps, and expected impact.

## Local OPSEC Verification

Before pushing or opening a pull request, run the automated guard:

```sh
make opsec
```

This checks for leaked private address ranges, key material, common token
prefixes, non-documentation email addresses, and forbidden trademark strings.
