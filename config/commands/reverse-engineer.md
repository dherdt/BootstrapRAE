---
description: Lawful REA investigation -> evidence -> blueprint -> runnable prototype
agent: build
---

Target: $ARGUMENTS

Work inside `/workspace`. Follow `AGENTS.md` and the preinstalled
`reverse-engineer-anything` skill.

Before touching the target:

1. Confirm that the operator owns the target or has written permission to
   analyse it. Read `docs/00-legal-and-scope.md` and fill in the scope.
2. Never copy proprietary code, text, images, fonts, or other assets. This is a
   clean-room reimplementation: extract behaviour, architecture, and data flows,
   then design original UI/content.
3. Respect the target's terms of service, robots policy, rate limits, and
   applicable law. Do not bypass authentication or paywalls, and do not attack
   the target.

Then run the REA workflow:

1. Map the target with the REA browser tools (`inspect_web_page`,
   `capture_web_screenshot`, `capture_browser_scenario`). Prefer
   `/usr/bin/chromium`; `REA_BROWSER_NO_SANDBOX=true` is already configured.
2. Capture API traffic and loaded JavaScript. Analyse bundles with
   `analyze_javascript_application` and use `inspect_web_network_capture` for
   recorded HAR/SAZ data.
3. Record evidence (URL, timestamp, tool, finding, limitation) as you go.
4. Write `docs/01-analysis-report.md` page by page: routes, features, modules,
   API endpoints, auth/session model, data model, third-party services, and
   unknowns.
5. Write `docs/02-blueprint.md`: page-by-page breakdown, component/module map,
   recommended stack, data flows, integration points, risks, and a clean-room
   implementation plan.
6. Implement a minimal but runnable prototype in this monorepo:
   - `apps/web` React + Vite
   - `apps/api` Node.js + Express
   - `services/analysis` Python + FastAPI
   All design and content must be original.
7. Run type checks/tests/builds and fix failures before reporting completion.
8. Summarise what is proven, what is inferred, and what still needs the
   operator's decision.

Keep the agent's conclusions tied to evidence. If a REA tool or provider is
unavailable, read the skill's `references/connection-and-recovery.md` and report
the blocker instead of guessing.
