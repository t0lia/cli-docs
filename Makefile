.PHONY: help install serve build clean deploy open

VENV := venv
MKDOCS := $(VENV)/bin/mkdocs

help:
	@echo "Available commands:"
	@echo "  make install  - Setup venv and install dependencies"
	@echo "  make serve    - Start development server"
	@echo "  make build    - Build static site"
	@echo "  make clean    - Remove site/ and venv/"
	@echo "  make deploy   - Deploy to GitHub Pages"
	@echo "  make open     - Open in browser"

install:
	python3 -m venv $(VENV)
	$(VENV)/bin/pip install -r requirements.txt

serve:
	$(MKDOCS) serve

build:
	$(MKDOCS) build

clean:
	rm -rf site/ $(VENV)

deploy:
	$(MKDOCS) gh-deploy

open:
	open http://127.0.0.1:8000
