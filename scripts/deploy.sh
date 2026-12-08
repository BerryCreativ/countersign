#!/usr/bin/env bash
# Deploy the cosign package and the countersign realm with gnokey.
#
#   KEY=mykey ./scripts/deploy.sh
#
# Optional: CHAIN_ID (default onyx-1), REMOTE (default the Onyx RPC),
# GNOKEY_HOME (default gnokey's own). The module paths in the two
# gnomod.toml files must use the g1 address of KEY.
set -euo pipefail
cd "$(dirname "$0")/.."

: "${KEY:?set KEY to the gnokey key name that signs the deploy}"
CHAIN_ID="${CHAIN_ID:-onyx-1}"
REMOTE="${REMOTE:-https://rpc.onyx.testnets.gno.land:443}"
HOME_FLAG=()
[ -n "${GNOKEY_HOME:-}" ] && HOME_FLAG=(-home "$GNOKEY_HOME")

modpath() { sed -n 's/^module = "\(.*\)"/\1/p' "$1/gnomod.toml"; }

deploy() {
  local dir="$1" path
  path="$(modpath "$dir")"
  echo "==> addpkg $path"
  gnokey maketx addpkg \
    -pkgdir "$dir" -pkgpath "$path" \
    -gas-fee 60000ugnot -gas-wanted 60000000 -max-deposit 20000000ugnot \
    -chainid "$CHAIN_ID" -remote "$REMOTE" -broadcast \
    "${HOME_FLAG[@]}" "$KEY"
  # A fresh package is enabled a few seconds after addpkg on the testnet.
  for _ in $(seq 1 30); do
    if gnokey query vm/qfile -data "$path" -remote "$REMOTE" 2>/dev/null | grep -q '\.gno'; then
      echo "    live: $path"; return 0
    fi
    sleep 4
  done
  echo "    $path is not enabled yet; check it later" >&2
}

deploy p/cosign
deploy r/countersign
