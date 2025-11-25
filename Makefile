# Detect Debian/Ubuntu package manager
APT ?= sudo apt-get

# Default port for manage.py
PORT ?= 8080

.PHONY: install-tools python sync run openbrowser quakelink compile lint clean

install-tools:
	$(APT) update
	$(APT) install -y curl build-essential python3-dev libpq-dev libxml2-dev \
		libxslt-dev gfortran pkg-config libgeos-dev texlive-full ghostscript \
		libproj-dev libnetcdf-dev git
	curl -LsSf https://astral.sh/uv/install.sh | sh
	~/.local/bin/uv python install 3.12

python:
	~/.local/bin/uv python install 3.12

sync:
	~/.local/bin/uv sync

run:
	~/.local/bin/uv run python manage.py runserver $(PORT)

openbrowser:
	~/.local/bin/uv run python manage.py openbrowser $(PORT)

quakelink:
	~/.local/bin/uv run python quakelink.py

compile:
	~/.local/bin/uv run python -m compileall caravan

lint:
	~/.local/bin/uv run ruff check

clean:
	rm -rf .venv .uv python*.dist-info __pycache__

