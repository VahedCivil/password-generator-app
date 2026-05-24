# PyPI Packaging Notes

This project includes screenshots and resource files that should also be distributed with the package.

The following files are included in source distributions:

- README.md
- LICENSE
- Images inside `imgs/`
- Qt stylesheets and resource files

The package is configured using:
- `pyproject.toml`
- `MANIFEST.in`

Build package:

```bash
python -m build
```

Upload to PyPI:

```bash
python -m twine upload dist/*
```
