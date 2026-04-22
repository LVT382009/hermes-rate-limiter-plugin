#!/bin/bash

# Hermes Rate Limiter Plugin Installer
# This script installs the rate limiter plugin for Hermes Agent

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_info() {
    echo -e "${NC}ℹ${NC} $1"
}

# Check if Hermes is installed
check_hermes() {
    print_info "Checking if Hermes is installed..."

    if command -v hermes &> /dev/null; then
        print_success "Hermes found at $(which hermes)"
        return 0
    else
        print_error "Hermes is not installed or not in PATH"
        print_info "Please install Hermes first: https://github.com/NousResearch/hermes-agent"
        exit 1
    fi
}

# Get Hermes home directory
get_hermes_home() {
    if [ -n "$HERMES_HOME" ]; then
        echo "$HERMES_HOME"
    else
        echo "$HOME/.hermes"
    fi
}

# Create plugin directory
create_plugin_dir() {
    local hermes_home=$(get_hermes_home)
    local plugin_dir="$hermes_home/plugins/rate-limiter"

    print_info "Creating plugin directory: $plugin_dir"
    mkdir -p "$plugin_dir"
    print_success "Plugin directory created"
}

# Copy plugin files
copy_plugin_files() {
    local hermes_home=$(get_hermes_home)
    local plugin_dir="$hermes_home/plugins/rate-limiter"
    local script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

    print_info "Copying plugin files..."

    # Copy all plugin files
    cp "$script_dir/rate-limiter/__init__.py" "$plugin_dir/"
    cp "$script_dir/rate-limiter/plugin.yaml" "$plugin_dir/"
    cp "$script_dir/rate-limiter/rate_limiter.py" "$plugin_dir/"
    cp "$script_dir/rate-limiter/commands.py" "$plugin_dir/"
    cp "$script_dir/rate-limiter/README.md" "$plugin_dir/"

    print_success "Plugin files copied"
}

# Verify installation
verify_installation() {
    local hermes_home=$(get_hermes_home)
    local plugin_dir="$hermes_home/plugins/rate-limiter"

    print_info "Verifying installation..."

    local required_files=(
        "__init__.py"
        "plugin.yaml"
        "rate_limiter.py"
        "commands.py"
        "README.md"
    )

    local missing_files=0
    for file in "${required_files[@]}"; do
        if [ ! -f "$plugin_dir/$file" ]; then
            print_error "Missing file: $file"
            missing_files=$((missing_files + 1))
        fi
    done

    if [ $missing_files -eq 0 ]; then
        print_success "All plugin files verified"
        return 0
    else
        print_error "Verification failed: $missing_files files missing"
        return 1
    fi
}

# Print usage instructions
print_usage() {
    echo ""
    echo "=========================================="
    echo "  Installation Complete!"
    echo "=========================================="
    echo ""
    echo "To use the rate limiter plugin:"
    echo ""
    echo "  1. Enable the plugin:"
    echo "     hermes plugins enable rate-limiter"
    echo ""
    echo "  2. Check rate limit status:"
    echo "     /ratelimit status"
    echo ""
    echo "  3. Clear rate limit state:"
    echo "     /ratelimit clear"
    echo ""
    echo "  4. Enable/disable rate limiter:"
    echo "     /ratelimit enable"
    echo "     /ratelimit disable"
    echo ""
    echo "  5. Set default cooldown (seconds):"
    echo "     /ratelimit set 300"
    echo ""
    echo "For more information, see:"
    echo "  $(get_hermes_home)/plugins/rate-limiter/README.md"
    echo ""
}

# Main installation
main() {
    echo ""
    echo "=========================================="
    echo "  Hermes Rate Limiter Plugin Installer"
    echo "=========================================="
    echo ""

    # Check if running as root
    if [ "$EUID" -eq 0 ]; then
        print_warning "Running as root is not recommended"
        print_info "The plugin will be installed for the root user"
        echo ""
    fi

    # Check Hermes installation
    check_hermes

    # Create plugin directory
    create_plugin_dir

    # Copy plugin files
    copy_plugin_files

    # Verify installation
    if verify_installation; then
        print_usage
        exit 0
    else
        print_error "Installation verification failed"
        exit 1
    fi
}

# Run main function
main "$@"
