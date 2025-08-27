#!/bin/bash

# CodeBangla Setup Verification Script
# This script verifies that all automation infrastructure is properly configured

set -e

echo "🔍 CodeBangla Setup Verification"
echo "================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print status
print_status() {
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ $1${NC}"
    else
        echo -e "${RED}❌ $1${NC}"
        exit 1
    fi
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

# Check Python installation
echo -e "\n${BLUE}📋 Checking Python Environment${NC}"
python3 --version
print_status "Python 3 is installed"

# Check if we're in a git repository
echo -e "\n${BLUE}📋 Checking Git Repository${NC}"
git status --porcelain > /dev/null 2>&1
print_status "Git repository detected"

# Check package structure
echo -e "\n${BLUE}📋 Checking Package Structure${NC}"

# Core package files
[ -f "codebangla/__init__.py" ]
print_status "Package __init__.py exists"

[ -f "codebangla/cli.py" ]
print_status "CLI module exists"

[ -f "codebangla/transpiler.py" ]
print_status "Transpiler module exists"

[ -f "codebangla/__main__.py" ]
print_status "Main entry point exists"

# Configuration files
[ -f "pyproject.toml" ]
print_status "pyproject.toml exists"

[ -f "requirements.txt" ]
print_status "requirements.txt exists"

[ -f "README.md" ]
print_status "README.md exists"

[ -f "LICENSE" ]
print_status "LICENSE exists"

# GitHub Actions workflows
echo -e "\n${BLUE}📋 Checking GitHub Actions${NC}"

[ -d ".github/workflows" ]
print_status "GitHub workflows directory exists"

[ -f ".github/workflows/ci.yml" ]
print_status "CI workflow exists"

[ -f ".github/workflows/publish.yml" ]
print_status "Publish workflow exists"

[ -f ".github/workflows/release.yml" ]
print_status "Release workflow exists"

[ -f ".github/dependabot.yml" ]
print_status "Dependabot configuration exists"

# Issue templates
[ -d ".github/ISSUE_TEMPLATE" ]
print_status "Issue templates directory exists"

# Security policy
[ -f ".github/SECURITY.md" ]
print_status "Security policy exists"

# Scripts
echo -e "\n${BLUE}📋 Checking Scripts${NC}"

[ -f "scripts/release.sh" ]
print_status "Release script exists"

[ -x "scripts/release.sh" ]
print_status "Release script is executable"

# Test package installation
echo -e "\n${BLUE}📋 Testing Package Installation${NC}"
pip install -e . > /dev/null 2>&1
print_status "Package installs successfully"

# Test CLI entry point
echo -e "\n${BLUE}📋 Testing CLI Entry Points${NC}"
which codebangla > /dev/null 2>&1
print_status "CLI command is available"

python -m codebangla --help > /dev/null 2>&1
print_status "Module execution works"

# Test package building
echo -e "\n${BLUE}📋 Testing Package Building${NC}"
python -m build --wheel --outdir dist/ > /dev/null 2>&1
print_status "Package builds successfully"

# Check if dist directory has wheel
[ -f "dist/codebangla-"*"-py3-none-any.whl" ]
print_status "Wheel file generated"

# Clean up dist directory
rm -rf dist/
print_info "Cleaned up build artifacts"

# Test basic functionality
echo -e "\n${BLUE}📋 Testing Basic Functionality${NC}"
echo 'দেখাও "Hello, World!"' | python -m codebangla > /dev/null 2>&1
print_status "Basic transpilation works"

# Check for potential issues
echo -e "\n${BLUE}📋 Checking for Potential Issues${NC}"

# Check if there are any Python syntax errors
python -m py_compile codebangla/*.py
print_status "No Python syntax errors"

# Check if all imports work
python -c "from codebangla import transpile; from codebangla.cli import main" > /dev/null 2>&1
print_status "All imports work correctly"

# Final summary
echo -e "\n${GREEN}🎉 Setup Verification Complete!${NC}"
echo -e "\n${BLUE}📋 Summary:${NC}"
echo "✅ Package structure is correct"
echo "✅ GitHub Actions workflows are configured"
echo "✅ CLI entry points work"
echo "✅ Package builds successfully"
echo "✅ Basic functionality works"

echo -e "\n${BLUE}📋 Next Steps:${NC}"
echo "1. Configure GitHub repository secrets:"
echo "   - PYPI_API_TOKEN"
echo "   - TEST_PYPI_API_TOKEN"
echo "   - CODECOV_TOKEN (optional)"
echo ""
echo "2. Push to GitHub to trigger CI workflow"
echo ""
echo "3. Create a release to trigger publishing:"
echo "   - Use GitHub Actions 'Release' workflow"
echo "   - Or use ./scripts/release.sh"
echo ""
echo "4. Monitor workflows in GitHub Actions tab"

echo -e "\n${GREEN}🚀 Your CodeBangla package is ready for automated deployment!${NC}"
