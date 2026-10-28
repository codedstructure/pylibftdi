import os
import sys
from importlib.metadata import version

sys.path.insert(0, os.path.abspath("../src"))

project = "pylibftdi"
copyright = "2010-2026, Ben Bass"
release = version("pylibftdi")
version = ".".join(release.split(".")[:2])

extensions = [
    "sphinx.ext.autodoc",
    "sphinx.ext.viewcode",
]

autodoc_member_order = "groupwise"
autodoc_default_options = {
    "special-members": "__init__",
}

exclude_patterns = ["_build"]
html_theme = "sphinx_rtd_theme"
