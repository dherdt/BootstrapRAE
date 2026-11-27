---
description: Prepare the analysis report, blueprint, prototype, and git handover
agent: build
---

Prepare this workspace for handover to another developer.

1. Verify `docs/01-analysis-report.md`, `docs/02-blueprint.md`, and
   `docs/03-rea-workflow.md` are complete, dated, and free of copied assets or
   proprietary text.
2. Verify the prototype runs:
   - `npm run typecheck`
   - `npm test`
   - `npm run build`
   - Python checks described in `services/analysis/README.md`
3. Remove secrets from tracked files. Confirm `.env` is ignored.
4. Review `git status`, create a clear commit, and print the commands needed to
   push to the operator's private repository. Do not push without an explicitly
   configured remote and the operator's approval.
5. Print a short handover summary: what is included, what is proven, what is
   incomplete, and the next three concrete tasks.
