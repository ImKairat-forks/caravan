# caravan

CARAVAN is a web-based framework for on-demand seismic risk assessment, developed by
GFZ Potsdam. It ingests QuakeLink/FDSN feeds, runs GMPE-based risk calculations,
and produces PDF/HTML/GMT reports.

## Requirements (Debian/Ubuntu)

- Python **3.12** runtime (managed by `uv`)
- [`uv`](https://docs.astral.sh/uv/) CLI (`curl -LsSf https://astral.sh/uv/install.sh | sh`)
- PostgreSQL with the CARAVAN schema and data sets
- GMT 5.x binaries plus gshhg/dcw data referenced by `caravan/static/report/gmt.conf`
- System packages: `build-essential`, `python3-dev`, `libpq-dev`, `libxml2-dev`, `libxslt-dev`,
  `gfortran`, `pkg-config`, `libgeos-dev`, `texlive-full`, etc.

## Environment setup

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
uv python install 3.12
uv sync
cp caravan/settings/user_options.example.py caravan/settings/user_options.py
edit caravan/settings/user_options.py     # configure DB + tessellation settings
```

`uv run <command>` executes inside the managed environment without sourcing
`.venv/bin/activate`. If you prefer the classic workflow, run
`source .venv/bin/activate`.

## QuakeLink integration

The QuakeLink plugin is configured in `caravan/settings/globals.py`
(`quakelink_conf`). Update the URL/filter values to match your deployment.

To start the QuakeLink bridge:

```bash
uv run python quakelink.py
```

It downloads events, hands them to the Caravan core, and writes results into the
database.

## Web application

```bash
uv run python manage.py runserver 8080
```

`manage.py openbrowser` (`uv run python manage.py o 8080`) launches a local test
server and opens the UI. For production, deploy `caravan.wsgi` with Apache + mod_wsgi
as described in `APACHE_INSTALLATION_README.txt`.

## Notes

- The probabilistic engine still depends on `mcerp` (pinned at 0.12, the latest
  available release). It is unmaintained; migrating to an actively supported
  uncertainty library remains on the roadmap.

See the `Makefile` for common commands (`make install-tools`, `make sync`, `make run`).
