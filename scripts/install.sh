#!/usr/bin/env bash
#
# VibeTap CLI Installer
# Usage: curl -sSL https://raw.githubusercontent.com/devtunehq/vibetap-claude-plugin/main/scripts/install.sh | bash
#
# This script downloads and installs the VibeTap CLI to ~/.local/bin
# No sudo required.

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

REPO="devtunehq/vibetap-cli"
INSTALL_DIR="${HOME}/.local/bin"
BINARY_NAME="vibetap"

info() {
    echo -e "${BLUE}[info]${NC} $1"
}

success() {
    echo -e "${GREEN}[success]${NC} $1"
}

warn() {
    echo -e "${YELLOW}[warn]${NC} $1"
}

error() {
    echo -e "${RED}[error]${NC} $1" >&2
    exit 1
}

# Detect OS
detect_os() {
    case "$(uname -s)" in
        Linux*)  echo "linux" ;;
        Darwin*) echo "darwin" ;;
        MINGW*|MSYS*|CYGWIN*) echo "windows" ;;
        *)       error "Unsupported operating system: $(uname -s)" ;;
    esac
}

# Detect architecture
detect_arch() {
    case "$(uname -m)" in
        x86_64|amd64)  echo "x86_64" ;;
        arm64|aarch64) echo "aarch64" ;;
        *)             error "Unsupported architecture: $(uname -m)" ;;
    esac
}

# Get latest release version from GitHub
get_latest_version() {
    local url="https://api.github.com/repos/${REPO}/releases/latest"

    if command -v curl &> /dev/null; then
        curl -sSL "$url" | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/'
    elif command -v wget &> /dev/null; then
        wget -qO- "$url" | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/'
    else
        error "Neither curl nor wget found. Please install one of them."
    fi
}

# Download file
download() {
    local url="$1"
    local output="$2"

    if command -v curl &> /dev/null; then
        curl -sSL "$url" -o "$output"
    elif command -v wget &> /dev/null; then
        wget -q "$url" -O "$output"
    else
        error "Neither curl nor wget found. Please install one of them."
    fi
}

# Main installation
main() {
    echo ""
    echo -e "${BLUE}╔═══════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║       VibeTap CLI Installer           ║${NC}"
    echo -e "${BLUE}╚═══════════════════════════════════════╝${NC}"
    echo ""

    # Detect platform
    local os=$(detect_os)
    local arch=$(detect_arch)
    info "Detected platform: ${os}-${arch}"

    # Get latest version
    info "Fetching latest version..."
    local version=$(get_latest_version)

    if [[ -z "$version" ]]; then
        error "Failed to determine latest version. Check your internet connection."
    fi

    info "Latest version: ${version}"

    # Construct download URL
    # Format: vibetap-{version}-{arch}-{os}.tar.gz
    # Example: vibetap-v1.0.0-x86_64-linux.tar.gz
    local filename="${BINARY_NAME}-${version}-${arch}-${os}"

    if [[ "$os" == "windows" ]]; then
        filename="${filename}.zip"
    else
        filename="${filename}.tar.gz"
    fi

    local download_url="https://github.com/${REPO}/releases/download/${version}/${filename}"
    info "Downloading from: ${download_url}"

    # Create temp directory
    local tmp_dir=$(mktemp -d)
    trap "rm -rf $tmp_dir" EXIT

    # Download
    local archive_path="${tmp_dir}/${filename}"
    download "$download_url" "$archive_path"

    # Extract
    info "Extracting..."
    if [[ "$os" == "windows" ]]; then
        unzip -q "$archive_path" -d "$tmp_dir"
    else
        tar -xzf "$archive_path" -C "$tmp_dir"
    fi

    # Create install directory
    mkdir -p "$INSTALL_DIR"

    # Install binary
    local binary_path="${tmp_dir}/${BINARY_NAME}"
    if [[ "$os" == "windows" ]]; then
        binary_path="${binary_path}.exe"
    fi

    if [[ ! -f "$binary_path" ]]; then
        # Try looking in subdirectory (some release formats)
        binary_path=$(find "$tmp_dir" -name "${BINARY_NAME}*" -type f | head -1)
    fi

    if [[ ! -f "$binary_path" ]]; then
        error "Binary not found in archive. Please report this issue."
    fi

    cp "$binary_path" "${INSTALL_DIR}/${BINARY_NAME}"
    chmod +x "${INSTALL_DIR}/${BINARY_NAME}"

    success "Installed ${BINARY_NAME} to ${INSTALL_DIR}/${BINARY_NAME}"

    # Check if in PATH
    if [[ ":$PATH:" != *":${INSTALL_DIR}:"* ]]; then
        warn "${INSTALL_DIR} is not in your PATH"
        echo ""
        echo "Add it to your shell config:"
        echo ""

        local shell_name=$(basename "$SHELL")
        case "$shell_name" in
            bash)
                echo "  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.bashrc"
                echo "  source ~/.bashrc"
                ;;
            zsh)
                echo "  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.zshrc"
                echo "  source ~/.zshrc"
                ;;
            fish)
                echo "  fish_add_path ~/.local/bin"
                ;;
            *)
                echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
                ;;
        esac
        echo ""
    fi

    # Verify installation
    if command -v vibetap &> /dev/null; then
        success "VibeTap CLI installed successfully!"
        echo ""
        vibetap --version
    else
        success "Installation complete!"
        echo ""
        echo "Run 'vibetap --version' to verify (you may need to restart your shell)"
    fi

    echo ""
    echo "Next steps:"
    echo "  1. Run 'vibetap auth login' to authenticate"
    echo "  2. Stage some changes with 'git add'"
    echo "  3. Run 'vibetap now' to generate test suggestions"
    echo ""
    echo "Documentation: https://vibetap.dev/docs"
    echo ""
}

main "$@"
