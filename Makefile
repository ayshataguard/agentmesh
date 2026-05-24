.PHONY: install dev test lint run clean

install:
	pip install -e .

dev:
	pip install -e ".[dev]"

test:
	pytest tests/ -v --cov=src

lint:
	ruff check src/ tests/
	mypy src/

run:
	python -m src.main

clean:
	rm -rf __pycache__ .pytest_cache .mypy_cache htmlcov .coverage dist build *.egg-info
