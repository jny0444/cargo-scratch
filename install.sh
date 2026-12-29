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

if [[ -t 1 && -z "${NO_COLOR:-}" ]]; then
  bold=$'\033[1m'
  dim=$'\033[2m'
  green=$'\033[32m'
  red=$'\033[31m'
  reset=$'\033[0m'
else
  bold=""
  dim=""
  green=""
  red=""
  reset=""
fi

mkdir -p "$(dirname "$dest")"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
  root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  src="$root/cargo-scratch"
  if [[ ! -f "$src" ]]; then
    echo "${red}cargo-scratch is missing next to install.sh ($root)${reset}" >&2
    exit 1
  fi
  cp "$src" "$tmp"
else
  command -v curl >/dev/null 2>&1 || {
    echo "${red}curl is required to download cargo-scratch${reset}" >&2
    exit 1
  }
  url="https://raw.githubusercontent.com/${repo}/${ref}/cargo-scratch"
  printf '%sDownloading%s %s\n' "$dim" "$reset" "$url"
  curl -fsSL "$url" -o "$tmp"
fi

if ! head -n 1 "$tmp" | grep -q 'bash'; then
  echo "${red}Refusing to install: file is not the cargo-scratch script.${reset}" >&2
  exit 1
fi

install -m 755 "$tmp" "$dest"
trap - EXIT
rm -f "$tmp"

bindir="$(cd "$(dirname "$dest")" && pwd)"
printf '\n'
printf '  %sinstalled%s  %s%s%s\n' "$green$bold" "$reset" "$dim" "$dest" "$reset"
case ":${PATH}:" in
  *":${bindir}:"*)
    printf '  run        %scargo-scratch --help%s\n' "$bold" "$reset"
    ;;
  *)
    printf '  add %s%s%s to PATH, then open a new shell\n' "$bold" "$bindir" "$reset"
    ;;
esac
printf '\n'
