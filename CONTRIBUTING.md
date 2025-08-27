# Contributing to CodeBangla

We love your input! We want to make contributing to CodeBangla as easy and transparent as possible, whether it's:

- Reporting a bug
- Discussing the current state of the code
- Submitting a fix
- Proposing new features
- Becoming a maintainer

## Development Process

We use GitHub to host code, to track issues and feature requests, as well as accept pull requests.

### Pull Requests

1. Fork the repo and create your branch from `main`.
2. If you've added code that should be tested, add tests.
3. If you've changed APIs, update the documentation.
4. Ensure the test suite passes.
5. Make sure your code lints.
6. Issue that pull request!

## Development Setup

### Prerequisites
- Python 3.8 or higher
- Git
- pip

### Setup Instructions

1. **Fork and clone the repository:**
   ```bash
   git clone https://github.com/your-username/codebangla.git
   cd codebangla
   ```

2. **Create a virtual environment:**
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. **Install development dependencies:**
   ```bash
   pip install -e ".[dev]"
   ```

4. **Install pre-commit hooks:**
   ```bash
   pre-commit install
   ```

5. **Run tests to verify setup:**
   ```bash
   pytest
   ```

## Code Style

We use several tools to maintain code quality:

- **Black** for code formatting
- **isort** for import sorting
- **flake8** for linting
- **mypy** for type checking

### Running Code Quality Checks

```bash
# Format code
black codebangla tests
isort codebangla tests

# Lint code
flake8 codebangla tests

# Type check
mypy codebangla

# Run all checks
tox
```

### Pre-commit Hooks

We use pre-commit hooks to ensure code quality. They will run automatically on commit, but you can also run them manually:

```bash
pre-commit run --all-files
```

## Testing

### Running Tests

```bash
# Run all tests
pytest

# Run with coverage
pytest --cov=codebangla

# Run specific test file
pytest tests/test_advanced.py

# Run with verbose output
pytest -v

# Run only fast tests
pytest -m "not slow"
```

### Writing Tests

- Write tests for all new functionality
- Use descriptive test names
- Follow the existing test structure
- Add docstrings to test functions
- Use fixtures for common test data

Example test:
```python
def test_function_transpilation():
    """Test that function definitions are correctly transpiled."""
    source = 'shuru my_func(x): phiredao x * 2'
    result = transpile(source)
    assert 'def my_func(x): return x * 2' in result
```

## Documentation

### Building Documentation

```bash
# Install documentation dependencies
pip install -e ".[docs]"

# Build documentation
cd docs
make html

# View documentation
open _build/html/index.html
```

### Writing Documentation

- Use clear, concise language
- Include code examples
- Update docstrings for all public functions
- Follow the existing documentation style

## Adding New Keywords

To add new Bangla keywords:

1. **Update mappings.py:**
   ```python
   KEYWORD_MAP = {
       # ... existing keywords ...
       "new_bangla_keyword": "python_keyword",
   }
   ```

2. **Add tests:**
   ```python
   def test_new_keyword():
       source = 'new_bangla_keyword(...)'
       result = transpile(source)
       assert 'python_keyword(...)' in result
   ```

3. **Update documentation:**
   - Add to keyword reference in README.md
   - Update examples if relevant

## Adding New Features

For major new features:

1. **Open an issue first** to discuss the feature
2. **Create a design document** for complex features
3. **Implement incrementally** with tests
4. **Update documentation** comprehensively
5. **Consider backward compatibility**

### Feature Development Checklist

- [ ] Issue created and discussed
- [ ] Tests written (aim for >90% coverage)
- [ ] Code implemented and reviewed
- [ ] Documentation updated
- [ ] Changelog updated
- [ ] Performance impact considered
- [ ] Backward compatibility maintained

## Performance Considerations

- Profile code changes with large files
- Consider memory usage implications
- Benchmark critical paths
- Use caching where appropriate
- Avoid unnecessary string operations

### Running Benchmarks

```bash
pytest --benchmark-only
```

## Release Process

1. **Update version** in `__init__.py` and `pyproject.toml`
2. **Update CHANGELOG.md** with new features and fixes
3. **Run full test suite** on multiple Python versions
4. **Build and test package** locally
5. **Create release PR** for review
6. **Tag release** after merge
7. **Build and publish** to PyPI

## Issue Guidelines

### Bug Reports

Use the bug report template and include:
- Python version
- CodeBangla version
- Minimal reproduction case
- Expected vs actual behavior
- Error messages (if any)

### Feature Requests

Use the feature request template and include:
- Clear description of the feature
- Use cases and motivation
- Possible implementation approach
- Backward compatibility considerations

## Community Guidelines

### Code of Conduct

- Be respectful and inclusive
- Welcome newcomers and help them learn
- Focus on what is best for the community
- Show empathy towards other community members

### Communication

- Use clear, descriptive commit messages
- Comment complex code sections
- Respond to issues and PRs promptly
- Ask for help when needed

## Getting Help

- **Documentation**: [codebangla.readthedocs.io](https://codebangla.readthedocs.io)
- **Discussions**: [GitHub Discussions](https://github.com/saky-semicolon/codebangla/discussions)
- **Issues**: [GitHub Issues](https://github.com/saky-semicolon/codebangla/issues)
- **Email**: team@codebangla.org

## Recognition

Contributors will be:
- Listed in CONTRIBUTORS.md
- Mentioned in release notes
- Invited to join the maintainer team (for significant contributions)

Thank you for contributing to CodeBangla! 🎉
