# 04 — Handover

## Deliverables

- [ ] `docs/01-analysis-report.md` — evidence-backed findings.
- [ ] `docs/02-blueprint.md` — clean-room technical blueprint.
- [ ] `apps/web` — original React/Vite UI.
- [ ] `apps/api` — Node.js/Express API.
- [ ] `services/analysis` — Python/FastAPI service.
- [ ] Tests, type checks, and builds pass.
- [ ] No secrets, captured credentials, or copied assets are tracked.

## Verification

```bash
npm run typecheck
npm test
npm run build

cd services/analysis
source .venv/bin/activate
ruff check .
pytest -q
```

## Repository

```bash
git status
git add -A
git commit -m "REA analysis blueprint and clean-room prototype"
git remote add origin <private-repo-url>
git push -u origin HEAD
```

Only the operator should add the remote and push. Never commit `.env`.

## Access handover

- Image reference: `rea-opencode:<tag>`
- OpenCode Web URL (local): `http://127.0.0.1:4096/`
- Basic auth user: `opencode`
- Password: delivered out of band, never in this repository.
- Provider credentials: delivered out of band or entered via `opencode auth login`.

## Known gaps

| Gap | Impact | Next action |
| --- | --- | --- |
|  |  |  |

## Next three tasks

1.
2.
3.
