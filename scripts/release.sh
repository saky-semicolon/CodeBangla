#!/bin/bash

# CodeBangla Release Automation Script
# This script helps automate the release process

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check required tools
check_requirements() {
    print_status "Checking requirements..."
    
    local missing_tools=()
    
    if ! command_exists python; then
        missing_tools+=("python")
    fi
    
    if ! command_exists git; then
        missing_tools+=("git")
    fi
    
    if [ ${#missing_tools[@]} -ne 0 ]; then
        print_error "Missing required tools: ${missing_tools[*]}"
        exit 1
    fi
    
    print_success "All requirements satisfied"
}

# Function to run tests
run_tests() {
    print_status "Running tests..."
    
    if command_exists pytest; then
        python -m pytest tests/ -v
    else
        python -m unittest discover tests/
    fi
    
    print_success "Tests passed"
}

# Function to bump version
bump_version() {
    local version_type=$1
    
    if [ -z "$version_type" ]; then
        print_error "Version type required (patch, minor, major)"
        exit 1
    fi
    
    print_status "Bumping $version_type version..."
    
    # Read current version
    local current_version=$(python -c "
import sys
sys.path.insert(0, '.')
from codebangla import __version__
print(__version__)
")
    
    print_status "Current version: $current_version"
    
    # Calculate new version (basic implementation)
    IFS='.' read -ra VERSION_PARTS <<< "$current_version"
    local major=${VERSION_PARTS[0]}
    local minor=${VERSION_PARTS[1]}
    local patch=${VERSION_PARTS[2]}
    
    case $version_type in
        "major")
            major=$((major + 1))
            minor=0
            patch=0
            ;;
        "minor")
            minor=$((minor + 1))
            patch=0
            ;;
        "patch")
            patch=$((patch + 1))
            ;;
        *)
            print_error "Invalid version type: $version_type"
            exit 1
            ;;
    esac
    
    local new_version="$major.$minor.$patch"
    print_status "New version: $new_version"
    
    # Update version in files
    sed -i.bak "s/__version__ = \".*\"/__version__ = \"$new_version\"/" codebangla/__init__.py
    sed -i.bak "s/version = \".*\"/version = \"$new_version\"/" pyproject.toml
    
    # Clean up backup files
    rm -f codebangla/__init__.py.bak pyproject.toml.bak
    
    print_success "Version bumped to $new_version"
    echo "$new_version"
}

# Function to build package
build_package() {
    print_status "Building package..."
    
    # Clean previous builds
    rm -rf build/ dist/ *.egg-info/
    
    # Install build dependencies if needed
    python -m pip install --upgrade build twine
    
    # Build package
    python -m build
    
    # Check package
    python -m twine check dist/*
    
    print_success "Package built successfully"
}

# Function to create git tag and push
create_tag() {
    local version=$1
    
    if [ -z "$version" ]; then
        print_error "Version required for tagging"
        exit 1
    fi
    
    print_status "Creating git tag v$version..."
    
    # Commit version changes
    git add codebangla/__init__.py pyproject.toml
    git commit -m "chore: bump version to $version"
    
    # Create tag
    git tag -a "v$version" -m "Release version $version"
    
    # Push changes and tag
    git push origin main
    git push origin "v$version"
    
    print_success "Tag v$version created and pushed"
}

# Function to publish to PyPI
publish_package() {
    local environment=${1:-"test"}
    
    print_status "Publishing to $environment PyPI..."
    
    if [ "$environment" = "test" ]; then
        python -m twine upload --repository testpypi dist/*
        print_success "Package published to Test PyPI"
        print_status "Install with: pip install --index-url https://test.pypi.org/simple/ codebangla"
    elif [ "$environment" = "production" ]; then
        read -p "Are you sure you want to publish to production PyPI? (y/N): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            python -m twine upload dist/*
            print_success "Package published to PyPI"
            print_status "Install with: pip install codebangla"
        else
            print_warning "Publication cancelled"
        fi
    else
        print_error "Invalid environment: $environment (use 'test' or 'production')"
        exit 1
    fi
}

# Main function
main() {
    local command=${1:-"help"}
    
    case $command in
        "check")
            check_requirements
            ;;
        "test")
            check_requirements
            run_tests
            ;;
        "bump")
            check_requirements
            local version_type=${2:-"patch"}
            local new_version=$(bump_version $version_type)
            ;;
        "build")
            check_requirements
            run_tests
            build_package
            ;;
        "release")
            check_requirements
            run_tests
            local version_type=${2:-"patch"}
            local new_version=$(bump_version $version_type)
            build_package
            create_tag $new_version
            print_success "Release $new_version ready!"
            print_status "To publish: ./scripts/release.sh publish [test|production]"
            ;;
        "publish")
            local environment=${2:-"test"}
            publish_package $environment
            ;;
        "help"|*)
            echo "CodeBangla Release Script"
            echo
            echo "Usage: $0 <command> [options]"
            echo
            echo "Commands:"
            echo "  check                    Check requirements"
            echo "  test                     Run tests"
            echo "  bump [patch|minor|major] Bump version (default: patch)"
            echo "  build                    Build package"
            echo "  release [patch|minor|major] Full release process"
            echo "  publish [test|production] Publish to PyPI"
            echo "  help                     Show this help"
            echo
            echo "Examples:"
            echo "  $0 test                  # Run tests"
            echo "  $0 bump minor            # Bump minor version"
            echo "  $0 release patch         # Create patch release"
            echo "  $0 publish test          # Publish to Test PyPI"
            echo "  $0 publish production    # Publish to PyPI"
            ;;
    esac
}

# Run main function with all arguments
main "$@"
