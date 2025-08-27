# Makefile for CodeBangla development

.PHONY: help clean clean-pyc clean-build clean-test lint test test-all coverage docs install develop uninstall build upload upload-test release

help:
	@echo "Available commands:"
	@echo "  clean       Remove all build, test, coverage and Python artifacts"
	@echo "  clean-pyc   Remove Python file artifacts"
	@echo "  clean-build Remove build artifacts"
	@echo "  clean-test  Remove test and coverage artifacts"
	@echo "  lint        Check code style"
	@echo "  test        Run tests quickly with the default Python"
	@echo "  test-all    Run tests on every Python version with tox"
	@echo "  coverage    Check code coverage quickly with the default Python"
	@echo "  docs        Generate Sphinx HTML documentation"
	@echo "  install     Install the package"
	@echo "  develop     Install the package in development mode"
	@echo "  uninstall   Uninstall the package"
	@echo "  build       Build package"
	@echo "  upload      Upload package to PyPI"
	@echo "  upload-test Upload package to Test PyPI"
	@echo "  release     Package and upload a release"

clean: clean-build clean-pyc clean-test

clean-pyc:
	find . -name '*.pyc' -exec rm -f {} +
	find . -name '*.pyo' -exec rm -f {} +
	find . -name '*~' -exec rm -f {} +
	find . -name '__pycache__' -exec rm -fr {} +

clean-build:
	rm -fr build/
	rm -fr dist/
	rm -fr .eggs/
	find . -name '*.egg-info' -exec rm -fr {} +
	find . -name '*.egg' -exec rm -f {} +

clean-test:
	rm -fr .tox/
	rm -f .coverage
	rm -fr htmlcov/
	rm -fr .pytest_cache/

lint:
	flake8 codebangla tests
	black --check codebangla tests
	isort --check-only codebangla tests

format:
	black codebangla tests
	isort codebangla tests

test:
	python -m pytest

test-all:
	tox

coverage:
	coverage run -m pytest
	coverage report -m
	coverage html

docs:
	$(MAKE) -C docs clean
	$(MAKE) -C docs html

install: clean
	pip install .

develop: clean
	pip install -e .

uninstall:
	pip uninstall codebangla

build: clean
	python -m build

upload: clean build
	python -m twine upload dist/*

upload-test: clean build
	python -m twine upload --repository testpypi dist/*

release: clean
	python setup.py sdist bdist_wheel
	twine upload dist/*

# Pre-commit hooks
pre-commit-install:
	pre-commit install

pre-commit-run:
	pre-commit run --all-files

# Development setup
dev-setup:
	pip install -e .
	pip install -r requirements-dev.txt
	pre-commit install

# Quick development tasks
quick-test:
	python -m pytest tests/test_simple.py -v

transpile-example:
	python -m codebangla examples/hello.bp

check-syntax:
	python -m py_compile codebangla/*.py
