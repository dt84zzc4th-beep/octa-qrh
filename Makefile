PYTHON ?= python3
TYPST  ?= typst
OPENSCAD ?= openscad
DIST   := dist
USB_DEMO := $(DIST)/usb-a-demo
PDF_DIR  := $(DIST)/pdf
STL_DIR  := $(DIST)/stl
STL_REPO := hardware-3d/stl

ADMIN_MAIN    := manuals/admin-qrh/main.typ
FAMILY_MAIN   := manuals/family-kit/main.typ
ENVELOPE_MAIN := manuals/family-kit/break-glass-envelope.typ
CODECARD_MAIN := manuals/family-kit/code-card.typ

.PHONY: help opsec test usb-demo pdf-en pdf-cs pdf stl stl-update verify verify-all clean

help:
	@echo "octa-qrh targets:"
	@echo "  make opsec      - Run clean-room OPSEC & trademark guard"
	@echo "  make test       - Run unit tests (tooling + STL mesh checks)"
	@echo "  make usb-demo   - Generate zero-secret USB-A template demo"
	@echo "  make pdf-en     - Compile all 4 English Typst PDFs (fail-fast)"
	@echo "  make pdf-cs     - Compile all 4 Czech Typst PDFs (fail-fast)"
	@echo "  make pdf        - Compile EN + CS Typst PDFs (8 files)"
	@echo "  make stl        - Compile OpenSCAD models into dist/stl/"
	@echo "  make stl-update - Rebuild tracked STL meshes in hardware-3d/stl/"
	@echo "  make verify     - Run opsec + test + usb-demo integrity check"
	@echo "  make verify-all - Run verify + compile all 8 PDFs"
	@echo "  make clean      - Remove generated build artifacts (dist/)"

opsec:
	$(PYTHON) tools/opsec_guard.py .

test:
	$(PYTHON) -m unittest discover -s tests -v

usb-demo:
	rm -rf $(USB_DEMO)
	$(PYTHON) tools/generate_usb_a.py --output $(USB_DEMO) --lang both --label OCTA-QRH-USB-A

pdf-en:
	@set -e; mkdir -p $(PDF_DIR); \
	command -v $(TYPST) >/dev/null 2>&1 || { echo "ERROR: typst not found"; exit 1; }; \
	echo "Building Admin QRH (EN)..."; \
	$(TYPST) compile --root . --input lang=en $(ADMIN_MAIN) $(PDF_DIR)/octa-qrh-admin-en.pdf; \
	echo "Building Book 0 / Family Guide (EN)..."; \
	$(TYPST) compile --root . --input lang=en $(FAMILY_MAIN) $(PDF_DIR)/octa-qrh-family-en.pdf; \
	echo "Building Break-Glass Envelope (EN)..."; \
	$(TYPST) compile --root . --input lang=en $(ENVELOPE_MAIN) $(PDF_DIR)/octa-qrh-envelope-en.pdf; \
	echo "Building Break-Glass Cards & Sealing Guide (EN)..."; \
	$(TYPST) compile --root . --input lang=en $(CODECARD_MAIN) $(PDF_DIR)/octa-qrh-codecard-en.pdf

pdf-cs:
	@set -e; mkdir -p $(PDF_DIR); \
	command -v $(TYPST) >/dev/null 2>&1 || { echo "ERROR: typst not found"; exit 1; }; \
	echo "Building Admin QRH (CS)..."; \
	$(TYPST) compile --root . --input lang=cs $(ADMIN_MAIN) $(PDF_DIR)/octa-qrh-admin-cs.pdf; \
	echo "Building Book 0 / Family Guide (CS)..."; \
	$(TYPST) compile --root . --input lang=cs $(FAMILY_MAIN) $(PDF_DIR)/octa-qrh-family-cs.pdf; \
	echo "Building Break-Glass Envelope (CS)..."; \
	$(TYPST) compile --root . --input lang=cs $(ENVELOPE_MAIN) $(PDF_DIR)/octa-qrh-envelope-cs.pdf; \
	echo "Building Break-Glass Cards & Sealing Guide (CS)..."; \
	$(TYPST) compile --root . --input lang=cs $(CODECARD_MAIN) $(PDF_DIR)/octa-qrh-codecard-cs.pdf

pdf: pdf-en pdf-cs

stl:
	@set -e; \
	if ! command -v $(OPENSCAD) >/dev/null 2>&1; then \
		echo "ERROR: openscad not found (pre-built meshes live in hardware-3d/stl/)"; exit 1; \
	fi; \
	mkdir -p $(STL_DIR); \
	for src in hardware-3d/scad/*.scad; do \
		name=$$(basename "$$src" .scad); \
		echo "Compiling $$src -> $(STL_DIR)/$$name.stl"; \
		$(OPENSCAD) -o "$(STL_DIR)/$$name.stl" "$$src"; \
		test -s "$(STL_DIR)/$$name.stl"; \
	done

stl-update:
	@set -e; \
	command -v $(OPENSCAD) >/dev/null 2>&1 || { echo "ERROR: openscad not found"; exit 1; }; \
	mkdir -p $(STL_REPO); \
	for src in hardware-3d/scad/*.scad; do \
		name=$$(basename "$$src" .scad); \
		echo "Compiling $$src -> $(STL_REPO)/$$name.stl"; \
		$(OPENSCAD) -o "$(STL_REPO)/$$name.stl" "$$src"; \
		test -s "$(STL_REPO)/$$name.stl"; \
	done

verify: opsec test usb-demo
	$(PYTHON) tools/generate_usb_a.py --output $(USB_DEMO) --verify

verify-all: verify pdf

clean:
	rm -rf $(DIST)
