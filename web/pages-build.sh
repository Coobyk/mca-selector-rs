#!/usr/bin/env bash
set -euo pipefail

export PATH="$HOME/.cargo/bin:$PATH"
if ! command -v cargo >/dev/null 2>&1; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs |
    sh -s -- -y --profile minimal --default-toolchain stable
  export PATH="$HOME/.cargo/bin:$PATH"
fi

rustup target add wasm32-unknown-unknown

if ! command -v wasm-pack >/dev/null 2>&1; then
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  curl -L -sSf "https://github.com/rustwasm/wasm-pack/releases/download/v0.15.1/wasm-pack-v0.15.1-x86_64-unknown-linux-musl.tar.gz" -o "$tmp/wasm-pack.tar.gz"
  tar -xzf "$tmp/wasm-pack.tar.gz" -C "$tmp" --strip-components=1
  mkdir -p "$HOME/.cargo/bin"
  install -m 755 "$tmp/wasm-pack" "$HOME/.cargo/bin/wasm-pack"
fi

bash web/build.sh
