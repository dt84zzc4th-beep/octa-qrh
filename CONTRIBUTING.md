# Contributing to octa-qrh

Thank you for helping improve `octa-qrh`! Every contribution makes homelab
emergency recovery clearer, safer, and easier to build physically.

## Core Guidelines

1. **Hardware & Software Agnostic:** Keep procedures, diagrams, and decision
   trees independent of any single vendor, hypervisor, or proprietary platform.
2. **Clean-Room & OPSEC First:**
   - Use only RFC 5737 documentation IPv4 ranges (`192.0.2.0/24`,
     `198.51.100.0/24`, `203.0.113.0/24`).
   - Use only reserved documentation domains (`.example`, `.invalid`) and
     placeholder emails (e.g., `admin@lab.example`).
   - Never commit personal overrides (`*.local.toml`, `*.local.typ`), real
     credentials, or private network topologies.
3. **Original Naming (No Trademarks):** Describe the visual style as
   *octagonal sci-fi / aviation-inspired*. Do not reference commercial sci-fi
   franchises in titles, covers, artwork, or filenames.
4. **Localization Parity:** English (`en`) is the primary language. Czech (`cs`)
   is maintained as the secondary edition. When updating structured copy or
   templates, please update both languages when possible—or note in your PR if
   a translation follow-up is needed.
5. **Dual Licensing:**
   - Code, Typst templates, scripts, and workflows are contributed under **MIT**
     (`LICENSE-CODE`).
   - Prose, cookbook documentation, and 3D models are contributed under
     **CC BY-SA 4.0** (`LICENSE-CONTENT`).

## Required Checks Before Opening a PR

Run both checks locally from the repository root:

```sh
make opsec
make test
```

If you modified Typst templates or OpenSCAD hardware models, also verify:

```sh
make pdf
make stl
```

## Pull Request Tips

- Keep PRs focused on a single improvement or fix.
- Include print test notes (material, layer height, nozzle, tolerances) when
  proposing changes to `hardware-3d/` parts.
- Include paper weight / lamination pouch thickness notes when proposing changes
  to `cookbook/` assembly guidance.
