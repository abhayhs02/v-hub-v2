#!/usr/bin/env bash
# Post-create setup for the Power BI PBIP workspace.
# Installs the tooling agents need to open and render design references in design-materials/.
set -euo pipefail

echo "==> Installing system packages (LibreOffice Impress, poppler, fonts)"
sudo apt-get update -y
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
  libreoffice-impress \
  poppler-utils \
  fonts-crosextra-carlito \
  fonts-crosextra-caladea \
  fonts-liberation2 \
  fontconfig
sudo rm -rf /var/lib/apt/lists/*
fc-cache -f >/dev/null

echo "==> Installing Python packages"
python3 -m pip install --user --upgrade --quiet -r .devcontainer/requirements.txt

echo "==> Installing Claude Code (home directory is not preserved across rebuilds)"
if ! command -v claude >/dev/null 2>&1; then
  curl -fsSL https://claude.ai/install.sh | bash
fi

echo "==> Tool check"
soffice --version || echo "WARN: soffice not found"
pdftoppm -v 2>&1 | head -1 || echo "WARN: pdftoppm not found"
python3 -c "import pptx, PIL; print('python-pptx', pptx.__version__, '| Pillow', PIL.__version__)"
echo "Note: Segoe UI is not available on Linux; LibreOffice renders substitute it. Use a PowerPoint-exported PDF for pixel-faithful reference."
echo "==> Post-create complete"
