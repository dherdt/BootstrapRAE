# AGENTS.md — Clean-room REA workspace

You are working inside a container prepared for lawful reverse engineering and a
clean-room reimplementation. Read this file before acting.

## Hard rules

1. **Authorization first.** Analyse only a target the operator owns or has
   written permission to examine. Fill in `docs/00-legal-and-scope.md` before
   capturing anything.
2. **No asset or code copying.** Do not copy source code, minified bundles,
   text, images, icons, fonts, videos, or other proprietary assets into this
   repository. Learn behaviour and architecture; design original UI and content.
3. **No access-control bypass.** Do not defeat authentication, paywalls,
   anti-bot systems, rate limits, or licensing checks. Do not attack the target.
4. **Evidence over guesses.** For every claim, record the URL, timestamp, REA
   tool, observation, and limitation. Put evidence under `docs/evidence/`.
5. **Secrets stay out of git.** Never commit `.env`, API keys, cookies, tokens,
   or captured credentials. Redact them in reports.
6. **Do not commit or push** unless the operator explicitly asks.

## Tools available

- OpenCode Web is served on port `4096` with HTTP basic auth.
- The `reverse-engineer-anything` skill is preinstalled at
  `/opt/opencode/skills/reverse-engineer-anything` and registered through
  `skills.paths`.
- The REA MCP server is registered as `rea`; its CLI is `rea`.
- Chromium is at `/usr/bin/chromium`; `REA_BROWSER_NO_SANDBOX=true` is set for
  container use.
- If REA tools are missing or a call fails, read the skill's
  `references/connection-and-recovery.md`. Run `rea doctor` for diagnosis. Do not
  reinstall random software to fix registration.
- Node.js, npm, pnpm, Python 3, pip, venv, git, ripgrep, jq, and fd are installed.

## Workflow

1. **Scope.** Fill `docs/00-legal-and-scope.md`: target, ownership/authorization,
   allowed pages and actions, rate limits, time window, exclusions.
2. **Observe.** Use REA browser tools (`inspect_web_page`,
   `capture_web_screenshot`, `capture_browser_scenario`) to map routes and flows.
   Use `analyze_javascript_application` on extracted/local bundles and
   `inspect_web_network_capture` for HAR/SAZ recordings.
3. **Report.** Write `docs/01-analysis-report.md` page by page: routes, visible
   features, components, API endpoints, auth/session model, data shapes,
   third-party services, and unknowns. Keep a distinction between observed,
   inferred, and unknown.
4. **Blueprint.** Write `docs/02-blueprint.md`: page-by-page breakdown, module
   map, recommended stack, data flows, integration points, risks, and a
   clean-room implementation plan.
5. **Prototype.** Implement original work in:
   - `apps/web` — React + Vite + TypeScript
   - `apps/api` — Node.js + Express + TypeScript
   - `services/analysis` — Python + FastAPI
6. **Verify.** Run the checks below and fix failures before reporting done.

## Commands

```bash
# Node / React / API
npm run dev            # Vite on :5173 + API on :3001
npm run typecheck
npm test
npm run build

# Python
cd services/analysis
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements-dev.txt
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
ruff check . && pytest -q
```

Use `npm run dev` in the background or a separate shell; do not block the agent
session. The Vite proxy forwards `/api` to the Node API on port `3001`.

## Output quality

- Prefer small, reviewable changes with clear commit-sized boundaries.
- Keep the report and blueprint current as findings change.
- State uncertainty explicitly. A missing feature is not evidence that it does
  not exist.
- Write in the operator's language unless asked otherwise.
