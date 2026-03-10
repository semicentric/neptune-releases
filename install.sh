#!/usr/bin/env bash
set -euo pipefail

REPO="neptune-re/neptune-releases"
INSTALL_DIR="/usr/local/bin"
BINARY_NAME="neptune"

get_platform() {
	local os arch
	os="$(uname -s)"
	arch="$(uname -m)"

	case "$os" in
	Linux) os="linux" ;;
	Darwin) os="macos" ;;
	*)
		echo "Unsupported OS: $os" >&2
		exit 1
		;;
	esac

	case "$arch" in
	x86_64 | amd64) arch="x64" ;;
	aarch64 | arm64) arch="arm64" ;;
	*)
		echo "Unsupported architecture: $arch" >&2
		exit 1
		;;
	esac

	echo "${BINARY_NAME}-${os}-${arch}"
}

main() {
	local asset url tmpdir

	asset="$(get_platform)"
	url="https://github.com/${REPO}/releases/latest/download/${asset}"
	tmpdir="$(mktemp -d)"

	echo "Downloading ${asset}..."
	if command -v curl &>/dev/null; then
		curl -fsSL -o "${tmpdir}/${BINARY_NAME}" "$url"
	elif command -v wget &>/dev/null; then
		wget -qO "${tmpdir}/${BINARY_NAME}" "$url"
	else
		echo "Neither curl nor wget found" >&2
		exit 1
	fi

	chmod +x "${tmpdir}/${BINARY_NAME}"

	if [ -w "$INSTALL_DIR" ]; then
		mv "${tmpdir}/${BINARY_NAME}" "${INSTALL_DIR}/${BINARY_NAME}"
	else
		echo "Installing to ${INSTALL_DIR} (requires sudo)..."
		sudo mv "${tmpdir}/${BINARY_NAME}" "${INSTALL_DIR}/${BINARY_NAME}"
	fi

	rm -rf "$tmpdir"

	echo "Neptune installed to ${INSTALL_DIR}/${BINARY_NAME}"
	echo "Run 'neptune --help' to get started."
}

main
