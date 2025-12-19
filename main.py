#!/usr/bin/env python3
"""
Main entry point for PDF Extractor.

This script serves as the main entry point for the application,
both for development and for PyInstaller bundling.
"""

import sys
from pathlib import Path

# Add src directory to path for proper imports
current_dir = Path(__file__).parent
src_dir = current_dir / "src"
if str(src_dir) not in sys.path:
    sys.path.insert(0, str(src_dir))

# Import and run the CLI
from cli import main

if __name__ == "__main__":
    main()