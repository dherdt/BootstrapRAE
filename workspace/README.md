# Blueprint Workbench

Starter monorepo for lawful reverse engineering with REA and a clean-room
reimplementation.

## Structure

```text
apps/web                 React + Vite + TypeScript
apps/api                 Node.js + Express + TypeScript
services/analysis        Python + FastAPI
docs/                    scope, analysis report, blueprint, REA workflow, handover
AGENTS.md                instructions for the coding agent
```

## Node quick start

Dependencies are preinstalled in the Docker image. On a plain host:

```bash
npm install
npm run dev        # Vite :5173 + API :3001
npm run typecheck
npm test
npm run build
```

The Vite dev server proxies `/api` to `http://127.0.0.1:3001`.

## Python quick start

```bash
cd services/analysis
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements-dev.txt
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
ruff check . && pytest -q
```

## Ports

| Service | Port |
| --- | --- |
| Vite | 5173 |
| Node API | 3001 |
| Python API | 8000 |
| OpenCode Web | 4096 |

## Workflow

1. Complete `docs/00-legal-and-scope.md`.
2. Run `/reverse-engineer <target-url>` in OpenCode Web.
3. Keep `docs/01-analysis-report.md` and `docs/02-blueprint.md` current.
4. Replace the starter UI and service stubs with original work.
5. Verify with the commands above and complete `docs/04-handover.md`.

Read `AGENTS.md` for the hard rules. Never copy source code, text, images, fonts,
or other proprietary assets from the target.
