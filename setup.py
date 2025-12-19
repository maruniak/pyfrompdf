"""
Setup скрипт для установки pyfrompdf как пакета.

Позволяет устанавливать пакет через pip и создавать исполняемые файлы.
"""

from setuptools import setup, find_packages
import os

# Чтение README
def read_readme():
    """Читает README файл для описания пакета."""
    here = os.path.abspath(os.path.dirname(__file__))
    readme_path = os.path.join(here, 'README.md')
    if os.path.exists(readme_path):
        with open(readme_path, encoding='utf-8') as f:
            return f.read()
    return "PDF extraction tool with CLI interface for Windows"

# Чтение requirements
def read_requirements():
    """Читает файл requirements.txt."""
    here = os.path.abspath(os.path.dirname(__file__))
    req_path = os.path.join(here, 'requirements.txt')
    if os.path.exists(req_path):
        with open(req_path, encoding='utf-8') as f:
            return [line.strip() for line in f if line.strip() and not line.startswith('#')]
    return []

setup(
    name="pyfrompdf",
    version="1.0.0",
    author="Python Developer",
    author_email="developer@example.com",
    description="Инструмент для извлечения данных из PDF файлов с CLI интерфейсом для Windows",
    long_description=read_readme(),
    long_description_content_type="text/markdown",
    url="https://github.com/yourusername/pyfrompdf",
    packages=find_packages(where="src"),
    package_dir={"": "src"},
    classifiers=[
        "Development Status :: 4 - Beta",
        "Intended Audience :: Developers",
        "License :: OSI Approved :: MIT License",
        "Operating System :: OS Independent",
        "Programming Language :: Python :: 3",
        "Programming Language :: Python :: 3.8",
        "Programming Language :: Python :: 3.9",
        "Programming Language :: Python :: 3.10",
        "Programming Language :: Python :: 3.11",
        "Topic :: Software Development :: Libraries :: Python Modules",
        "Topic :: Utilities",
    ],
    python_requires=">=3.8",
    install_requires=read_requirements(),
    entry_points={
        "console_scripts": [
            "pyfrompdf=src.cli:main",
        ],
    },
    include_package_data=True,
    zip_safe=False,
)