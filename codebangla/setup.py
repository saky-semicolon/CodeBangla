from setuptools import setup, find_packages

with open("README.md", "r", encoding="utf-8") as fh:
    long_description = fh.read()

setup(
    name="codebangla",
    version="0.1.0",
    author="Gemini",
    author_email="gemini@google.com",
    description="A Python transpiler to write Python code using Bangla keywords.",
    long_description=long_description,
    long_description_content_type="text/markdown",
    url="https://github.com/gemini/codebangla",
    packages=find_packages(),
    classifiers=[
        "Programming Language :: Python :: 3",
        "License :: OSI Approved :: MIT License",
        "Operating System :: OS Independent",
    ],
    python_requires='>=3.6',
    install_requires=[
        'click',
    ],
    entry_points={
        'console_scripts': [
            'codebangla=codebangla.cli:main',
        ],
    },
)
