# devops-scripts/python

Python programs written while learning DevOps/Cloud. Each one carries a Bash
concept over to Python — input validation, exit codes, iterating over structured
data — applied to the kind of data a cloud API actually returns.

## Programs

| program | what it does |
|---|---|
| `01-podstawy.py` | Basics of lists and dictionaries: reading values, iterating with a `for` loop, counting matches with an `if` condition. Output formatted with f-strings. |
| `02-json.py` | Reads a `.json` file with the standard `json` library and reports on its contents. Same processing as `01-podstawy.py`, but the data comes from a file instead of being hard-coded — data separated from code. |
| `03-cli.py` | Reports on VMs from a JSON file shaped like a real `az vm list -d` response. Takes the file path as a CLI argument (`argparse`), handles missing-file and malformed-JSON errors with distinct exit codes, and reads nested fields safely via `.get()` to avoid `KeyError`. |

## Usage

### `03-cli.py <path-to-json>`

```bash
python 03-cli.py vms.json
```

| code | meaning |
|---|---|
| 0 | success |
| 2 | missing argument (argparse default) |
| 3 | file is not valid JSON (`JSONDecodeError`) |
| 4 | file not found (`FileNotFoundError`) |

## Setup

Tested on Ubuntu 24.04. Ubuntu ships `venv` as a separate package:

```bash
sudo apt update
sudo apt install -y python3.12-venv
```

On RHEL/Rocky the equivalent is `python3-devel`.

Create and activate a virtual environment:

```bash
python3 -m venv .venv        # create the environment in ./.venv
source .venv/bin/activate    # activate it (prompt gets a (.venv) prefix)
python --version             # confirm it points at the venv
```

Install dependencies from the pinned list:

```bash
pip install -r requirements.txt
```

Leave the environment with `deactivate`.

## Conventions

- `.venv/` is never committed — it lives in `.gitignore`; `requirements.txt` is
  the source of truth, so the environment is reproducible from the repo
- imports ordered per PEP 8 (standard library, alphabetical)
- nested JSON fields read with `.get()` and a default, not `[...]`, to survive
  incomplete data
- error messages go to `stderr`; exit codes distinguish the cause of failure
- `main` branch protected by a ruleset — every change goes through a Pull Request

## Requirements

- Python 3.6+ (developed on 3.12)
- dependencies listed in `requirements.txt`