#!/usr/bin/env bash

set -e

REPO_URL="${TUYA_IPC_TERMINAL_REPO:-https://github.com/noweheere/tuya-ipc-terminal.git}"
REPO_REF="${TUYA_IPC_TERMINAL_REF:-main}"
INSTALL_DIR="${TUYA_IPC_TERMINAL_INSTALL_DIR:-$HOME/.local/bin}"

if ! command -v git >/dev/null 2>&1; then
  echo "git is required to install tuya-ipc-terminal." >&2
  exit 1
fi

if ! command -v go >/dev/null 2>&1; then
  echo "Go is required to build tuya-ipc-terminal (https://go.dev/dl/)." >&2
  exit 1
fi

TMP_DIR="$(mktemp -d)"
cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

git clone --depth 1 --branch "$REPO_REF" "$REPO_URL" "$TMP_DIR/tuya-ipc-terminal"
cd "$TMP_DIR/tuya-ipc-terminal"
./build.sh

mkdir -p "$INSTALL_DIR"
install -m 0755 tuya-ipc-terminal "$INSTALL_DIR/tuya-ipc-terminal"

echo ""
echo "tuya-ipc-terminal installed to ${INSTALL_DIR}/tuya-ipc-terminal"
case ":$PATH:" in
  *":$INSTALL_DIR:"*) ;;
  *) echo "Add ${INSTALL_DIR} to your PATH to run it globally." ;;
esac
