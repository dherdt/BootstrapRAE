# Python analysis service

FastAPI starter for analysis metadata, scope validation, and future report
generation.

## Setup

```bash
cd services/analysis
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements-dev.txt
```

## Run

```bash
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

## Check

```bash
ruff check .
pytest -q
```
