SHELL := /bin/bash

.PHONY: help install dev web api build test typecheck py-setup py-run py-check

help:
	@printf '%s\n' \
	  'make install     npm install' \
	  'make dev         Vite + Node API' \
	  'make web         Vite only (:5173)' \
	  'make api         Node API only (:3001)' \
	  'make build       Build web + API' \
	  'make test        Run Node tests' \
	  'make typecheck   Type-check web + API' \
	  'make py-setup    Create Python venv and install deps' \
	  'make py-run      FastAPI on :8000' \
	  'make py-check    ruff + pytest'

install:
	npm install

dev:
	npm run dev

web:
	npm run dev:web

api:
	npm run dev:api

build:
	npm run build

test:
	npm test

typecheck:
	npm run typecheck

py-setup:
	cd services/analysis && python3 -m venv .venv && .venv/bin/pip install -r requirements-dev.txt

py-run:
	cd services/analysis && .venv/bin/uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload

py-check:
	cd services/analysis && .venv/bin/ruff check . && .venv/bin/pytest -q
