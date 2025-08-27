#!/bin/bash

# Simple script to test package publishing workflow

set -e

echo "🔍 Testing Package Publishing Workflow"
echo "======================================="

echo "📋 Testing package installation..."
python -c "import codebangla; print('✅ Package imports successfully')"

echo "📋 Testing CLI entry points..."
python -m codebangla --help > /dev/null && echo "✅ CLI works via module"
command -v codebangla > /dev/null && echo "✅ CLI command available" || echo "ℹ️ CLI command not in PATH (but module works)"

echo "📋 Testing package build..."
python -m build --wheel > /dev/null 2>&1 && echo "✅ Package builds successfully"

echo "📋 Testing basic functionality..."
echo 'chhap("Hello World")' | python -m codebangla && echo "✅ Basic transpilation works"

echo ""
echo "🎉 Package Publishing Workflow Test Complete!"
echo ""
echo "📋 Next Steps for GitHub Actions:"
echo "1. Push changes to GitHub"
echo "2. GitHub Actions will automatically run CI tests"
echo "3. For publishing, create a release or push a tag"
echo ""
