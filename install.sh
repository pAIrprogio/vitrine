#!/usr/bin/env sh
set -eu

REPO="pAIrprogio/vitrine"
INSTALL_DIR="${VITRINE_INSTALL_DIR:-${HOME}/.local/bin}"

uname_s="$(uname -s)"
uname_m="$(uname -m)"

case "$uname_s" in
  Darwin) os="darwin" ;;
  Linux) os="linux" ;;
  *) echo "Unsupported OS: $uname_s" >&2; exit 1 ;;
esac

case "$uname_m" in
  arm64|aarch64) arch="arm64" ;;
  x86_64|amd64) arch="x64" ;;
  *) echo "Unsupported arch: $uname_m" >&2; exit 1 ;;
esac

binary="vitrine-${os}-${arch}"
url="https://github.com/${REPO}/releases/latest/download/${binary}"

echo "Downloading $url"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
curl -fL "$url" -o "${tmp}/${binary}"
chmod +x "${tmp}/${binary}"

mkdir -p "$INSTALL_DIR"
mv "${tmp}/${binary}" "${INSTALL_DIR}/vitrine"

echo "Installed vitrine to ${INSTALL_DIR}/vitrine"
case ":$PATH:" in
  *":${INSTALL_DIR}:"*) ;;
  *) echo "Add ${INSTALL_DIR} to your PATH" ;;
esac
