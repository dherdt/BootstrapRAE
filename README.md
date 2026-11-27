# REA and OpenCode Web: Dockerized Reverse Engineering Environment

A ready-to-build Docker setup (Dockerfile + configuration) for starting lawful
website reverse engineering immediately, intended for developers, security researchers, and authorized analysts who need a reproducible environment for analyzing, documenting, and prototyping web applications within legal and ethical boundaries.

Included:

- **OpenCode Web** (v1, pinned) with HTTP basic auth
- **REA / Reverse-Engineering-Anything** as CLI + MCP server (`rea`)
- **Preinstalled skill** `reverse-engineer-anything`
- **Chromium** for REA browser observation
- **Node.js 22 + npm + pnpm**, **Python 3 + pip + venv**, **git**
- **Starter monorepo**: [React](https://react.dev/) + [Vite](https://vitejs.dev/) + [TypeScript](https://www.typescriptlang.org/), [Node.js](https://nodejs.org/) + [Express](https://expressjs.com/), [Python](https://www.python.org/) + [FastAPI](https://fastapi.tiangolo.com/)
- Document templates for scope, analysis report, blueprint, and handover

> This repository provides the Dockerfile and all configuration files. It does
> **not** contain a prebuilt image and does not push anything automatically.

---

## 1. Requirements

- Docker Engine 24+ with Compose v2
- Internet access during the build (npm, Debian packages)
- An API key for a model provider supported by OpenCode, **or** a locally
  reachable OpenAI-compatible endpoint

The image contains **no** API keys and **no** default password.

---

## 2. Quick start

```bash
cp .env.example .env
```

Set at least the following in `.env`:

```dotenv
# Set a strong password (minimum 12 characters, mix of upper/lowercase letters, numbers, and symbols)
OPENCODE_SERVER_PASSWORD=<your-strong-password>
# optional; otherwise use `opencode auth login` later:
ANTHROPIC_API_KEY=...
```

Generate a password:

```bash
openssl rand -base64 24
```

Then:

```bash
docker compose build
docker compose up -d
docker compose logs -f
```
Open: [http://127.0.0.1:4096/](http://127.0.0.1:4096/)
Open: **http://127.0.0.1:4096/**

Login:

- User: `opencode` (or `OPENCODE_SERVER_USERNAME` from `.env`)
- Password: `OPENCODE_SERVER_PASSWORD` from `.env`
The container binds to `127.0.0.1` by default. For remote access, see [section 7](#7-security).
The container binds to `127.0.0.1` by default. For remote access, see section 7.

---

## 3. Configure a model provider

### Option A: interactive login (recommended)

```bash
docker compose exec opencode opencode auth login
```

Credentials are persisted in the `opencode-data` volume.

### Option B: API key via `.env`

Set one of the keys in `.env`, for example `ANTHROPIC_API_KEY`,
`OPENAI_API_KEY`, `OPENROUTER_API_KEY`, `GOOGLE_GENERATIVE_AI_API_KEY`,
`DEEPSEEK_API_KEY`, `XAI_API_KEY`, or `GROQ_API_KEY`. Then:

```bash
docker compose up -d --force-recreate
```

Select the model in the web UI afterwards. No default model is configured on
purpose, so the image is not tied to a single provider.

Persistent provider/model changes made in the UI are written to the container
filesystem under `~/.config/opencode`. For reproducible changes, edit
`config/opencode.json` and rebuild the image, or mount your own config file via
`OPENCODE_CONFIG`.

### Local endpoint (e.g. LM Studio / Ollama)

The endpoint must be reachable from inside the container. On Linux you can add
`host.docker.internal` via `extra_hosts`; on macOS/Windows it is already
available. Example for LM Studio:

```yaml
extra_hosts:
  - "host.docker.internal:host-gateway"
```

Then add a provider in `config/opencode.json` or mount your own configuration
via `OPENCODE_CONFIG`. The bundled config is intentionally minimal.

---

## 4. Use REA

The skill is preinstalled at:

```text
/opt/opencode/skills/reverse-engineer-anything
```

and registered through `skills.paths` in `config/opencode.json`.

The MCP server is registered globally in `~/.config/opencode/opencode.json`:

```json
"rea": {
  "type": "local",
  "command": ["/usr/local/bin/rea", "mcp"],
  "enabled": true
}
```
Chromium is available at `/usr/bin/chromium`. Because of the container sandbox,
`REA_BROWSER_NO_SANDBOX=true` is set. 

> **Note:** Disabling the Chromium sandbox (`NO_SANDBOX`) reduces browser process isolation and may increase risk if untrusted content is loaded; this is generally acceptable in a trusted, isolated container but should not be used for general web browsing or in multi-tenant environments.
`REA_BROWSER_NO_SANDBOX=true` is set.

### First investigation

In OpenCode Web:

```text
/reverse-engineer https://your-authorized-domain.example
```

Or directly:

```text
Use the reverse-engineer-anything skill. Map https://example.com, capture the
pages, API traffic and bundles, save evidence, and update
docs/01-analysis-report.md. Do not copy assets.
```

### Check REA

```bash
docker compose exec opencode rea doctor
docker compose exec opencode rea --help
```

If REA tools are missing in the agent, restart OpenCode
(`docker compose restart opencode`). The skill reference
`references/connection-and-recovery.md` describes the recovery ladder.

---

## 5. Workspace

On first start, an empty `/workspace` is populated from `/opt/rea-starter`. The
`workspace` named volume survives container recreation.

```text
workspace/
  AGENTS.md                  hard rules + workflow for the agent
  apps/web/                  React + Vite + TypeScript
  apps/api/                  Node.js + Express + TypeScript
  services/analysis/         Python + FastAPI
  docs/
    00-legal-and-scope.md    complete before any analysis
    01-analysis-report.md    evidence-backed report
    02-blueprint.md          clean-room blueprint
    03-rea-workflow.md       REA playbook
    04-handover.md           handover checklist
    evidence/                screenshots, HAR/SAZ, notes
```

### Start the dev servers

```bash
docker compose exec opencode bash
cd /workspace
Ports (all bound to `127.0.0.1`):

| Service        | Port  |
| -------------- | ----- |
| OpenCode Web   | 4096  |
| Vite / React   | 5173  |
| Node API       | 3001  |
| Python API     | 8000  |

> **Note:** To change these ports, edit the `ports:` section in `docker-compose.yml` or update the configuration files for each service as needed. Make sure to also adjust any client or environment settings that reference these ports.
| Vite / React | 5173 |
| Node API | 3001 |
| Python API | 8000 |

Python:

```bash
cd /workspace/services/analysis
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements-dev.txt
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

### Bind mount instead of a named volume

To edit the workspace directly on the host:

```yaml
volumes:
  - ./workspace:/workspace
```

Copy the starter into it first and fix permissions:

```bash
The container runs as UID/GID `1000` (`node`).
If your host uses a different UID/GID and you encounter permission issues, you can adjust the container's user by setting the `user:` field in `docker-compose.yml` (e.g., `user: "${UID}:${GID}"`) and exporting your UID/GID in the `.env` file.
  'cp -a /opt/rea-starter/. /workspace/'
sudo chown -R 1000:1000 ./workspace
```

The container runs as UID/GID `1000` (`node`).

---

## 6. Configuration details

### `config/opencode.json`

- `autoupdate: false` — reproducible image
- `share: "disabled"` — no public session links
- REA MCP server including the Chromium environment
- `edit`/`bash`/`webfetch` allowed because the container is the security boundary
- Access outside `/workspace` remains `ask`

### `config/commands/`

- `/reverse-engineer <url>` — full workflow from scope to prototype
- `/handover` — prepare report, blueprint, tests, and git handover

### Build arguments

Override them in `.env` or at build time:

```bash
docker compose build \
  --build-arg OPENCODE_VERSION=1.17.18 \
  --build-arg REA_VERSION=6.10.1
```

Currently pinned:

| Component | Version |
> **⚠️ WARNING:** REA 6.10.1 requires Node `^22.23.4 || ^24.22.1 || >=26.12.1`.  
> Keep this boundary in mind when changing the Node version.
| OpenCode | 1.17.18 |
| REA | 6.10.1 |
| pnpm | 12.23.0 |

REA 6.10.1 requires Node `^22.23.4 || ^24.22.1 || >=26.12.1`. Keep this boundary
> [!WARNING]
> **OpenCode Web is a full coding agent with shell access.** Treat the port like

---

## 7. Security

**OpenCode Web is a full coding agent with shell access.** Treat the port like
SSH access.

- The container binds only to `127.0.0.1`.
- `OPENCODE_SERVER_PASSWORD` is required; Compose refuses to start without it.
- HTTP basic auth is also active. For public reachability, still put a
  TLS-terminating reverse proxy with its own authentication in front.
- **Do not** expose it directly to the internet.
- The dev ports `5173`, `3001`, and `8000` have **no** authentication of their
  own. They are localhost-bound only for that reason. **Never expose these ports publicly**—doing so would allow unauthenticated access to your development servers, which poses a significant security risk.
```bash
ssh -L 4096:127.0.0.1:4096 user@server
# then locally: http://127.0.0.1:4096/
```

- The dev ports `5173`, `3001`, and `8000` have **no** authentication of their
  own. They are localhost-bound only for that reason. Never expose them publicly.
- Inject API keys only via `.env` or `opencode auth login`; never commit them.
- Do not write the password into `docs/` or chat transcripts.
- The container intentionally grants broad agent permissions. For untrusted
  targets, additionally restrict network egress and resources.

---

> **Warning:** do **not** copy source code, text, images, fonts, or other assets. This is essential for legal compliance.

This setup is intended for authorized analysis:

- analyse only websites you own or for which you have written permission,
- respect terms of service, robots policy, rate limits, and privacy law,
- do not bypass authentication, paywalls, or anti-bot systems,
- do **not** copy source code, text, images, fonts, or other assets,
- understand behaviour and architecture, then build UI and content entirely from
  scratch.

`workspace/docs/00-legal-and-scope.md` must be completed before any capture.
`AGENTS.md` and the `/reverse-engineer` command enforce these rules for the
agent.

---

## 9. Handover to another person

### Option A: image archive

```bash
make build
make export                 # creates rea-opencode-<tag>.tar.gz
make import FILE=rea-opencode-1.0.0.tar.gz
```

The archive contains the image but **not** the `.env` file. Deliver the password
and provider keys separately and securely. On the receiving side:

```bash
cp .env.example .env    # set password/keys
docker compose up -d
```

### Option B: private registry

```bash
docker tag rea-opencode:1.0.0 registry.example.com/team/rea-opencode:1.0.0
docker login registry.example.com
docker push registry.example.com/team/rea-opencode:1.0.0
```

Then set `image:` in `docker-compose.yml` to the registry reference and remove
`build:` (or use `docker compose pull`).

### Project repository

The workspace is a git repository after the first start. For the private
repository requested by the project:

```bash
Only the operator configures the remote and pushes. Sensitive files such as `.env` (which contains passwords and API keys) are excluded by `.gitignore` and should never be committed to version control. Always ensure that no credentials or secrets are added to the repository.
git commit -m "REA analysis, blueprint and clean-room prototype"
git remote add origin <private-repo-url>
git push -u origin HEAD
```

Only the operator configures the remote and pushes. `.env` is excluded by
`.gitignore`.

---

## 10. Files

```text
Dockerfile
docker-compose.yml
.env.example
Makefile
config/
  opencode.json
  commands/reverse-engineer.md
  commands/handover.md
skill/reverse-engineer-anything/     # vendored from morluto/rea 6.10.1
licenses/rea-LICENSE
scripts/
  entrypoint.sh
  healthcheck.sh
  export-image.sh
  import-image.sh
workspace/                           # starter, copied to /workspace
THIRD_PARTY_NOTICES.md
```

| `OPENCODE_SERVER_PASSWORD is required` | Create `.env` and set the password ([see Quick start](#2-quick-start)) |

## 11. Troubleshooting

| Problem | Solution |
| --- | --- |
| `OPENCODE_SERVER_PASSWORD is required` | Create `.env` and set the password |
| Web UI returns 401 | Use the user/password from `.env` |
| REA tools missing in the agent | `docker compose exec opencode rea doctor`; restart the container |
| Chromium does not start | `REA_BROWSER_NO_SANDBOX=true` is set; check `shm_size: 1gb` |
| `npm run dev` port already in use | Check ports 5173/3001 in the container; adjust host mapping |
| Bind mount: permission denied | `sudo chown -R 1000:1000 ./workspace` |
| Node engine error in REA | Check the Node version against `^22.23.4 || ^24.22.1` |
| Model unavailable | Run `opencode auth login` again and select the model in the UI |

Logs:

```bash
docker compose logs -f --tail=200
docker compose exec opencode opencode --version
docker compose exec opencode rea --version
```
