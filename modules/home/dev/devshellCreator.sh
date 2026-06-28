#!/usr/bin/env bash


set -e

TEMPLATES_DIR="${TEMPLATES_DIR:-@module_dir@/templates}"
PKGS_DIR="${PKGS_DIR:-@module_dir@/pkgLists}"

usage() {
  echo "Usage: mkproject <IDE> [Modules]"
  echo ""
  echo "IDEs:"
  for i in "$TEMPLATES_DIR"/*/; do
    echo "  $(basename "$i")"
  done
  echo ""
  echo "Modules:"
  echo ""
  echo "(\"base\" always comes with its corresponding IDE)"
  echo ""
  echo "  pkg lists:"
  for m in "$PKGS_DIR"/*.nix; do
    echo "    $(basename "$m" .nix)"
  done
  for t in "$TEMPLATES_DIR"/*/; do
    echo "  $(basename "$t"):"
    for m in "$t"/modules/*.nix; do
      echo "    $(basename "$m" .nix)"
    done
  done
  exit 1
}

[[ $# -lt 1 ]] && usage

IDE=$1
shift
MODULES=("$@")

if [[ ! -d "$TEMPLATES_DIR/$IDE" ]]; then
  echo "Error: template '$IDE' not found"
  exit 1
fi

echo "Copying template: $IDE"
cp "$TEMPLATES_DIR/$IDE/flake.nix" ./flake.nix

mkdir -p ./flakeAssets/$IDE
mkdir -p ./flakeAssets/pkgs

if [[ -f "$TEMPLATES_DIR/$IDE/modules/base.nix"  ]]; then
  cp $TEMPLATES_DIR/$IDE/modules/base.nix ./flakeAssets/$IDE
fi

for m in "${MODULES[@]}"; do
  found=0

  if [[ -f "$PKGS_DIR/$m.nix" ]]; then
    echo "Adding pkg list: $m"
    cp "$PKGS_DIR/$m.nix" "./flakeAssets/pkgs/$m.nix"
    found=1
  fi

  if [[ -f "$TEMPLATES_DIR/$IDE/modules/$m.nix" ]]; then
    echo "Adding $IDE module: $m"
    cp "$TEMPLATES_DIR/$IDE/modules/$m.nix" "./flakeAssets/$IDE/$m.nix"
    found=1
  fi

  if [[ $found -eq 0 ]]; then
    echo "Warning: no files found for module '$m', skipping"
  fi
done

chmod u+w ./flake.nix
chmod -R u+w ./flakeAssets

echo ""
echo "Done. Run \"nix develop\" to enter the shell."
