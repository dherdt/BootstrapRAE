SHELL := /bin/bash

.PHONY: help build up down restart logs shell auth doctor export import clean

help:
	@printf '%s\n' \
	  'make build    Build the Docker image' \
	  'make up       Start the environment in the background' \
	  'make down     Stop and remove the containers' \
	  'make logs     Follow container logs' \
	  'make shell    Open a shell in the container' \
	  'make auth     Run the OpenCode provider login' \
	  'make doctor   Check REA installation and MCP readiness' \
	  'make export   Save the image as a .tar.gz for handover' \
	  'make import   Load an exported image archive'

build:
	docker compose build

up:
	docker compose up -d

down:
	docker compose down

restart:
	docker compose restart

logs:
	docker compose logs -f --tail=200

shell:
	docker compose exec opencode bash

auth:
	docker compose exec opencode opencode auth login

doctor:
	docker compose exec opencode rea doctor

export:
	./scripts/export-image.sh

import:
	@test -n "$(FILE)" || { echo "Usage: make import FILE=rea-opencode-1.0.0.tar.gz"; exit 1; }
	./scripts/import-image.sh "$(FILE)"

clean:
	docker compose down -v --remove-orphans
