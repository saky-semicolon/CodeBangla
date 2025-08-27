# Deployment Guide

This guide covers how to deploy CodeBangla packages and set up automated publishing.

## Prerequisites

1. **GitHub Repository Setup**
   - Repository must be public or have appropriate permissions
   - GitHub Actions enabled
   - Appropriate secrets configured

2. **PyPI Account Setup**
   - Account on [PyPI](https://pypi.org) and [Test PyPI](https://test.pypi.org)
   - API tokens generated for both platforms
   - Two-factor authentication enabled (recommended)

## GitHub Secrets Configuration

Configure the following secrets in your GitHub repository settings (`Settings > Secrets and variables > Actions`):

### Required Secrets

1. **`PYPI_API_TOKEN`**
   - Production PyPI API token
   - Used for publishing to PyPI
   - Generate at: https://pypi.org/manage/account/token/

2. **`TEST_PYPI_API_TOKEN`**
   - Test PyPI API token
   - Used for publishing to Test PyPI
   - Generate at: https://test.pypi.org/manage/account/token/

3. **`CODECOV_TOKEN`** (Optional)
   - Codecov integration token
   - Used for code coverage reporting
   - Generate at: https://codecov.io

### Environment Setup

Create the following environments in GitHub Actions:

1. **`test-pypi`** environment
   - For Test PyPI deployments
   - No deployment protection rules needed

2. **`pypi`** environment
   - For production PyPI deployments
   - **Recommended:** Enable deployment protection rules
   - **Recommended:** Require review from maintainers

## Automated Publishing Workflows

### 1. Continuous Integration (CI)

Triggered on:
- Push to `main` or `develop` branches
- Pull requests to `main`

Actions:
- Run tests across multiple Python versions and OS
- Type checking with mypy
- Code coverage reporting
- Documentation building

### 2. Package Publishing

Triggered on:
- GitHub release creation (for PyPI)
- Tag pushes starting with `v` (for Test PyPI)

Actions:
- Run full test suite
- Build wheel and source distribution
- Publish to appropriate PyPI environment
- Create GitHub release with assets

### 3. Manual Release Creation

Triggered manually via GitHub Actions:
- Workflow dispatch with version input
- Automatic version bumping
- Tag creation and pushing
- GitHub release creation

## Release Process

### Automated Release (Recommended)

1. **Create a Release via GitHub Actions:**
   ```bash
   # Go to GitHub Actions tab
   # Select "Release" workflow
   # Click "Run workflow"
   # Enter version (e.g., 0.2.1)
   # Select release type (patch/minor/major)
   ```

2. **Publishing will happen automatically:**
   - Test PyPI: On tag creation
   - Production PyPI: On GitHub release

### Manual Release

1. **Update Version:**
   ```bash
   # Using the release script
   ./scripts/release.sh bump patch  # or minor/major
   ```

2. **Run Tests:**
   ```bash
   ./scripts/release.sh test
   ```

3. **Build Package:**
   ```bash
   ./scripts/release.sh build
   ```

4. **Create Tag and Push:**
   ```bash
   ./scripts/release.sh release patch
   ```

5. **Publish:**
   ```bash
   # To Test PyPI
   ./scripts/release.sh publish test
   
   # To Production PyPI
   ./scripts/release.sh publish production
   ```

## Local Development Setup

### 1. Clone and Setup

```bash
git clone https://github.com/saky-semicolon/codebangla.git
cd codebangla
pip install -e ".[dev,test]"
```

### 2. Pre-commit Hooks

```bash
pre-commit install
```

### 3. Run Tests

```bash
pytest tests/ -v --cov=codebangla
```

### 4. Format Code

```bash
black codebangla tests
isort codebangla tests
```

### 5. Type Check

```bash
mypy codebangla
```

## Package Installation

### From PyPI (Stable)

```bash
pip install codebangla
```

### From Test PyPI (Development)

```bash
pip install --index-url https://test.pypi.org/simple/ codebangla
```

### From Source (Latest)

```bash
pip install git+https://github.com/saky-semicolon/codebangla.git
```

### Development Installation

```bash
git clone https://github.com/saky-semicolon/codebangla.git
cd codebangla
pip install -e ".[dev,test,docs]"
```

## Monitoring and Maintenance

### 1. GitHub Actions

Monitor workflow runs in the Actions tab:
- CI should pass on all branches
- Publishing should succeed without errors
- Failed workflows should be investigated promptly

### 2. PyPI Statistics

Monitor package statistics:
- Download counts
- User feedback
- Issue reports

### 3. Dependencies

Dependencies are automatically updated via Dependabot:
- Weekly updates scheduled
- Security updates prioritized
- Review and merge dependency PRs

### 4. Documentation

Documentation is automatically built and deployed:
- On pushes to main branch
- Deployed to GitHub Pages
- Available at: https://codebangla.readthedocs.io

## Troubleshooting

### Common Issues

1. **Publishing Fails:**
   - Check API token validity
   - Verify environment configuration
   - Ensure version number is unique

2. **Tests Fail:**
   - Check for dependency conflicts
   - Verify Python version compatibility
   - Review test output for specific failures

3. **Build Errors:**
   - Update build dependencies
   - Check pyproject.toml configuration
   - Verify all required files are included

### Getting Help

- **Issues:** https://github.com/saky-semicolon/codebangla/issues
- **Discussions:** https://github.com/saky-semicolon/codebangla/discussions
- **Security:** https://github.com/saky-semicolon/codebangla/security
- **Email:** team@codebangla.org

## Security Considerations

1. **Secrets Management:**
   - Never commit API tokens to the repository
   - Rotate tokens regularly
   - Use environment-specific tokens

2. **Code Review:**
   - All changes should be reviewed
   - Automated security scanning enabled
   - Dependency vulnerability monitoring

3. **Release Verification:**
   - Test releases thoroughly before production
   - Verify package contents and metadata
   - Monitor for unauthorized releases

## Backup and Recovery

1. **Repository Backup:**
   - GitHub provides automatic backups
   - Consider additional backup solutions for critical data

2. **Release Assets:**
   - All releases are stored on GitHub
   - PyPI serves as additional distribution backup

3. **Documentation:**
   - Documentation source is in repository
   - Built documentation available on multiple platforms
