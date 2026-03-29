.PHONY: help setup test lint build

help:
	@echo "Makefile for media-sorter"
	@echo ""
	@echo "Usage:"
	@echo "    make [target]"
	@echo ""
	@echo "Targets:"
	@echo "    help      Show this help message"
	@echo "    setup     Create a virtual environment and install dependencies"
	@echo "    test      Run tests"
	@echo "    lint      Run linter"
	@echo "    build     Build the application"

setup:
	python3 -m venv .venv
	. .venv/bin/activate && pip install -r requirements.txt

test:
	PYTHONPATH=src python -m unittest discover -s tests

lint:
	ruff check .

build:
	python build.py
