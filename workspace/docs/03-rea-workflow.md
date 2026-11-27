# 03 — REA workflow

This is the operator playbook for the preinstalled REA skill and MCP server.

## 0. Prerequisites

- OpenCode Web is running and you are signed in at `http://127.0.0.1:4096/`.
- A model provider is configured (`opencode auth login` or an API key in `.env`).
- The target is authorized and `docs/00-legal-and-scope.md` is complete.
- Chromium is available at `/usr/bin/chromium`.
- `rea doctor` reports a working environment:

```bash
docker compose exec opencode rea doctor
```

## 1. Start an investigation

In OpenCode Web, run:

```text
/reverse-engineer https://target.example
```

Or ask directly:

```text
Use the reverse-engineer-anything skill. Map https://target.example without
signing in. Record the pages, navigation, visible features, bundles, and API
calls. Save evidence and update docs/01-analysis-report.md. Do not copy assets.
```

## 2. Observe pages

Use REA tools rather than ad-hoc scraping:

- `inspect_web_page` — page structure without actions.
- `capture_web_screenshot` — layout evidence when it matters.
- `capture_browser_scenario` — declarative click/fill/navigate flows, optional
  network capture and accessibility snapshots.
- `list_browser_targets` — only when the operator already has a browser target
  open and connected.

For a signed-in flow, use a disposable test account and declare secrets as
environment variables; never paste passwords into chat.

## 3. Capture network and bundles

- Save HAR/SAZ captures under `docs/evidence/` and inspect them with
  `inspect_web_network_capture`.
- Extract or copy JavaScript bundles locally for static analysis, then run
  `analyze_javascript_application` on the local directory or ASAR.
- Record API origins explicitly. Passive capture defaults to the page origin;
  data APIs often live on another origin.

## 4. Write the report

Update `docs/01-analysis-report.md` continuously. For each finding, record:

- what was observed,
- which page/route/API it belongs to,
- the tool and timestamp,
- the limitation or uncertainty.

## 5. Write the blueprint

Translate the report into `docs/02-blueprint.md`. Do not copy the target's
design. Specify an original page structure, component system, data contracts,
and implementation plan.

## 6. Build and verify

```bash
npm run typecheck
npm test
npm run build

cd services/analysis
source .venv/bin/activate
ruff check .
pytest -q
```

Start the dev servers when you need a browser preview:

```bash
npm run dev
```

## 7. Handover

Run `/handover` in OpenCode or follow `docs/04-handover.md`. Do not push to a
remote until the operator configures it and explicitly approves.
