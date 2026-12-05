#!/bin/sh
# Interactive installer for vibe-reader (Linux).
set -eu

REPO="exec-cmd/vibe-reader"
REPO_URL="https://github.com/$REPO"
INSTALL_DIR="${VIBE_READER_INSTALL_DIR:-$HOME/.local/bin}"

err() {
	printf 'error: %s\n' "$*" >&2
	exit 1
}

need_cmd() {
	if ! command -v "$1" >/dev/null 2>&1; then
		err "required command '$1' not found"
	fi
}

download() {
	url=$1
	out=$2
	if command -v curl >/dev/null 2>&1; then
		curl -fsSL "$url" -o "$out"
	elif command -v wget >/dev/null 2>&1; then
		wget -qO "$out" "$url"
	else
		err "curl or wget is required to download release files"
	fi
}

fetch_latest_tag() {
	if [ -n "${VIBE_READER_VERSION:-}" ]; then
		case "$VIBE_READER_VERSION" in
		v*) printf '%s\n' "$VIBE_READER_VERSION" ;;
		*) printf 'v%s\n' "$VIBE_READER_VERSION" ;;
		esac
		return 0
	fi

	tag=""
	if command -v curl >/dev/null 2>&1; then
		tag=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" 2>/dev/null \
			| sed -n 's/.*"tag_name":[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1 || true)
		if [ -z "$tag" ]; then
			effective=$(curl -fsSLI -o /dev/null -w '%{url_effective}' "$REPO_URL/releases/latest" 2>/dev/null || true)
			case "$effective" in
			*/releases/tag/*) tag=${effective##*/releases/tag/} ;;
			esac
		fi
	elif command -v wget >/dev/null 2>&1; then
		tag=$(wget -qO- "https://api.github.com/repos/$REPO/releases/latest" 2>/dev/null \
			| sed -n 's/.*"tag_name":[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1 || true)
	else
		err "curl or wget is required to query GitHub Releases"
	fi

	if [ -z "$tag" ]; then
		err "could not determine latest GitHub Release tag (check $REPO_URL/releases)"
	fi
	printf '%s\n' "$tag"
}

verify_checksum() {
	sums_file=$1
	asset_file=$2
	asset_name=$3
	if ! command -v sha256sum >/dev/null 2>&1; then
		return 0
	fi
	expected=$(awk -v f="$asset_name" '$2 == f || $2 == ("*" f) { print $1; exit }' "$sums_file")
	if [ -z "$expected" ]; then
		return 0
	fi
	actual=$(sha256sum "$asset_file" | awk '{ print $1 }')
	if [ "$actual" != "$expected" ]; then
		err "SHA256 mismatch for $asset_name (expected $expected, got $actual)"
	fi
	printf 'Verified SHA256 checksum for %s\n' "$asset_name"
}

check_path() {
	dir=$1
	case ":${PATH:-}:" in
	*":$dir:"*) ;;
	*)
		printf '\nNote: %s is not in your PATH.\n' "$dir"
		printf 'Add this line to your shell profile (~/.bashrc, ~/.zshrc, etc.):\n'
		printf '  export PATH="%s:$PATH"\n' "$dir"
		;;
	esac
}

os=$(uname -s)
arch=$(uname -m)

if [ "$os" != "Linux" ]; then
	printf 'vibe-reader is a Linux desktop application (detected OS: %s).\n' "$os" >&2
	printf 'For building from source on Linux (Rust 1.90+ and WebKitGTK 4.1):\n' >&2
	printf '  git clone %s.git && cd vibe-reader\n' "$REPO_URL" >&2
	printf '  cargo install --path src/cli && cargo install --path src/gui\n' >&2
	exit 1
fi

if [ "$arch" != "x86_64" ] && [ "$arch" != "amd64" ]; then
	printf 'Prebuilt releases are only available for Linux x86_64 (detected: %s).\n' "$arch" >&2
	printf 'Build from source instead (requires Rust 1.90+ and WebKitGTK 4.1):\n' >&2
	printf '  git clone %s.git\n' "$REPO_URL" >&2
	printf '  cd vibe-reader\n' >&2
	printf '  cargo install --path src/cli\n' >&2
	printf '  cargo install --path src/gui\n' >&2
	exit 1
fi

choice="1"
if [ -r /dev/tty ]; then
	printf 'Choose how to install vibe-reader:\n' >/dev/tty
	printf '  1) Prebuilt binaries (vibe-reader + vibe-reader-gui -> %s) [default]\n' "$INSTALL_DIR" >/dev/tty
	printf '  2) AppImage (vibe-reader.AppImage -> %s/vibe-reader.AppImage)\n' "$INSTALL_DIR" >/dev/tty
	printf '  3) Build from source (git clone + cargo install)\n' >/dev/tty
	printf 'Select [1-3] (default 1): ' >/dev/tty
	if IFS= read -r reply </dev/tty; then
		if [ -n "$reply" ]; then
			choice=$reply
		fi
	fi
fi

tmp=$(mktemp -d)
cleanup() {
	if [ -n "${tmp:-}" ] && [ -d "$tmp" ]; then
		rm -rf "$tmp"
	fi
}
trap cleanup EXIT INT TERM

case "$choice" in
1)
	need_cmd tar
	tag=$(fetch_latest_tag)
	ver=${tag#v}
	asset="vibe-reader-${ver}-x86_64-linux.tar.gz"
	base_url="$REPO_URL/releases/download/$tag"

	printf 'Downloading %s (%s)...\n' "$asset" "$tag"
	download "$base_url/$asset" "$tmp/$asset"
	if download "$base_url/SHA256SUMS" "$tmp/SHA256SUMS" 2>/dev/null; then
		verify_checksum "$tmp/SHA256SUMS" "$tmp/$asset" "$asset"
	fi

	tar -xzf "$tmp/$asset" -C "$tmp"
	pkg_dir="$tmp/vibe-reader-${ver}-x86_64-linux"
	if [ ! -f "$pkg_dir/vibe-reader" ] || [ ! -f "$pkg_dir/vibe-reader-gui" ]; then
		err "expected binaries not found inside $asset"
	fi

	mkdir -p "$INSTALL_DIR"
	install -m 755 "$pkg_dir/vibe-reader" "$INSTALL_DIR/vibe-reader"
	install -m 755 "$pkg_dir/vibe-reader-gui" "$INSTALL_DIR/vibe-reader-gui"

	printf '\nInstalled vibe-reader %s to %s\n' "$tag" "$INSTALL_DIR"
	check_path "$INSTALL_DIR"
	printf '\nQuick start:\n'
	printf '  vibe-reader --help\n'
	printf '  vibe-reader-gui\n'
	;;
2)
	tag=$(fetch_latest_tag)
	ver=${tag#v}
	asset="vibe-reader-${ver}-x86_64.AppImage"
	base_url="$REPO_URL/releases/download/$tag"

	printf 'Downloading %s (%s)...\n' "$asset" "$tag"
	download "$base_url/$asset" "$tmp/$asset"
	if download "$base_url/SHA256SUMS" "$tmp/SHA256SUMS" 2>/dev/null; then
		verify_checksum "$tmp/SHA256SUMS" "$tmp/$asset" "$asset"
	fi

	mkdir -p "$INSTALL_DIR"
	install -m 755 "$tmp/$asset" "$INSTALL_DIR/vibe-reader.AppImage"

	printf '\nInstalled %s (%s) to %s/vibe-reader.AppImage\n' "$asset" "$tag" "$INSTALL_DIR"
	check_path "$INSTALL_DIR"
	printf '\nQuick start:\n'
	printf '  vibe-reader.AppImage\n'
	;;
3)
	need_cmd git
	if ! command -v cargo >/dev/null 2>&1; then
		err "cargo not found; install Rust 1.90+ (https://rustup.rs) and WebKitGTK 4.1 first"
	fi
	printf 'Cloning %s...\n' "$REPO_URL"
	git clone --depth 1 "$REPO_URL.git" "$tmp/vibe-reader"
	printf 'Building and installing vibe-reader CLI and GUI...\n'
	(
		cd "$tmp/vibe-reader"
		cargo install --path src/cli
		cargo install --path src/gui
	)
	cargo_bin="${CARGO_HOME:-$HOME/.cargo}/bin"
	printf '\nInstalled vibe-reader and vibe-reader-gui via cargo into %s\n' "$cargo_bin"
	check_path "$cargo_bin"
	printf '\nQuick start:\n'
	printf '  vibe-reader --help\n'
	printf '  vibe-reader-gui\n'
	;;
*)
	err "invalid selection '$choice' (expected 1, 2, or 3)"
	;;
esac
