"""
Legacy setuptools shim.

The project metadata lives in pyproject.toml, but some tooling still imports
setup.py directly. Defer to setuptools so editable installs/builds continue to
work.
"""

from __future__ import annotations

from setuptools import setup


if __name__ == "__main__":
    setup()