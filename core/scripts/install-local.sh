#!/bin/sh
# Builds a release binary into ~/.local/bin (replacing any older one), then
# restarts the core the planned way so running terminals pick up the new build
# (never handing this shell's environment to a core it has to start).
set -eu
cd "$(dirname "$0")/.."
nice -n 10 cargo build --release
bin="${HC_INSTALL_DIR:-$HOME/.local/bin}"
mkdir -p "$bin"
if [ "$(uname -s)" = Darwin ]; then
  app="target/release/TERATRON Core.app"
  rm -rf "$app"
  sh scripts/mac-bundle target/release/teratron-core "$app"
  bash scripts/mac-sign "$app"
  "$app/Contents/MacOS/teratron-core" --hc-install-bundle "$app/Contents/MacOS/teratron-core" "$bin/teratron-core"
else
  install -m 755 target/release/teratron-core "$bin/teratron-core.new"
  mv -f "$bin/teratron-core.new" "$bin/teratron-core"
fi
[ -e "$bin/hc" ] || [ -L "$bin/hc" ] || ln -s teratron-core "$bin/hc"
sh scripts/restart-core.sh "$bin/teratron-core"
