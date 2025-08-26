# -*- coding: utf-8 -*-

"""Command-line interface for CodeBangla."""

import click
import subprocess
import sys
import os

from .transpiler import transpile

@click.group()
def main():
    """CodeBangla: Write Python with Bangla keywords."""
    pass

@main.command()
@click.argument('filepath', type=click.Path(exists=True))
def run(filepath):
    """Transpile and run a .bp file directly."""
    if not filepath.endswith('.bp'):
        click.echo("Error: Input file must have a .bp extension.", err=True)
        sys.exit(1)

    with open(filepath, 'r', encoding='utf-8') as f:
        source_code = f.read()

    python_code = transpile(source_code)

    # Execute the transpiled Python code
    try:
        exec(python_code, globals())
    except Exception as e:
        click.echo(f"Error during execution: {e}", err=True)
        sys.exit(1)

@main.command()
@click.argument('filepath', type=click.Path(exists=True))
@click.option('-o', '--output', 'output_path', type=click.Path(), help="Output path for the compiled .py file.")
def compile(filepath, output_path):
    """Transpile a .bp file and save it as a .py file."""
    if not filepath.endswith('.bp'):
        click.echo("Error: Input file must have a .bp extension.", err=True)
        sys.exit(1)

    if not output_path:
        output_path = filepath.replace('.bp', '.py')

    with open(filepath, 'r', encoding='utf-8') as f:
        source_code = f.read()

    python_code = transpile(source_code)

    with open(output_path, 'w', encoding='utf-8') as f:
        f.write(python_code)

    click.echo(f"Successfully compiled {filepath} to {output_path}")

if __name__ == '__main__':
    main()
