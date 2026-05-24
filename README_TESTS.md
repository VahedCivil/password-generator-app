# Professional Pytest Suite

This test suite includes:

- Core password generator tests
- Password validation tests
- CLI tests
- Automatic src path handling via conftest.py

## Install pytest

```bash
pip install pytest
```

## Run tests

```bash
pytest -v
```

## Run a single file

```bash
pytest tests/test_generator.py -v
```

## Run CLI tests

```bash
pytest tests/test_cli.py -v
```
