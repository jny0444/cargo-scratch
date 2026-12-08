#!/usr/bin/env bash
# Install cargo-scratch into ~/.local/bin.
#
# From a clone:
#   ./install.sh
#
# From GitHub:
#   curl -fsSL https://raw.githubusercontent.com/jny0444/cargo-scratch/main/install.sh | bash
set -euo pipefail

dest="${CARGO_SCRATCH_DEST:-$HOME/.local/bin/cargo-scratch}"
repo="${CARGO_SCRATCH_REPO:-jny0444/cargo-scratch}"
ref="${CARGO_SCRATCH_REF:-main}"

mkdir -p "$(dirname "$dest")"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
  root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  src="$root/cargo-scratch"
  if [[ ! -f "$src" ]]; then
    echo "cargo-scratch is missing next to install.sh ($root)" >&2
    exit 1
  fi
  cp "$src" "$tmp"
else
  command -v curl >/dev/null 2>&1 || {
    echo "curl is required to download cargo-scratch" >&2
    exit 1
  }
  url="https://raw.githubusercontent.com/${repo}/${ref}/cargo-scratch"
  printf 'Downloading %s\n' "$url"
  curl -fsSL "$url" -o "$tmp"
fi

if ! head -n 1 "$tmp" | grep -q 'bash'; then
  echo "Refusing to install: file is not the cargo-scratch script." >&2
  exit 1
fi

install -m 755 "$tmp" "$dest"
trap - EXIT
rm -f "$tmp"

bindir="$(cd "$(dirname "$dest")" && pwd)"
printf '\n'
printf '  installed  %s\n' "$dest"
case ":${PATH}:" in
  *":${bindir}:"*)
    printf '  run        cargo-scratch --help\n'
    ;;
  *)
    printf '  add %s to PATH, then open a new shell\n' "$bindir"
    ;;
esac
printf '\n'
