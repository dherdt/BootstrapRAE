# 02 — Clean-room blueprint

Status: draft
Derived from: `docs/01-analysis-report.md`
Constraint: original design, content, and code only.

## Product goal

- Target audience:
- Core value proposition:
- What is intentionally different from the source product:
- Success criteria:

## Page-by-page plan

| Page | Purpose | Primary actions | Data needed | Components | Original design notes |
| --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |

## Module map

| Module | Responsibility | Public interface | Owner app | Notes |
| --- | --- | --- | --- | --- |
|  |  |  |  |  |

## Recommended stack

- Frontend: React + Vite + TypeScript
- Backend: Node.js + Express + TypeScript
- Analysis/automation: Python + FastAPI
- Data store: (choose and justify)
- Auth: (choose and justify)
- Hosting: (choose and justify)
- Observability: (choose and justify)

## Data flows

For each critical journey, describe the request/response path and the data that
crosses each boundary.

1. Journey:
   - UI event →
   - Client state →
   - API request →
   - Service/domain logic →
   - Persistence/external call →
   - Response/UI update

## API draft

| Method | Path | Purpose | Auth | Request | Response | Notes |
| --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |  |

## Data model draft

| Entity | Fields | Constraints | Indexes | Notes |
| --- | --- | --- | --- | --- |
|  |  |  |  |  |

## Integration points

| Integration | Direction | Contract | Failure mode | Retry/limits |
| --- | --- | --- | --- | --- |
|  |  |  |  |  |

## Clean-room checklist

- [ ] No source code, text, images, fonts, or assets copied from the target.
- [ ] UI layout, copy, naming, and visual identity are original.
- [ ] Behaviour is specified from evidence, not guessed.
- [ ] API contracts are independently designed.
- [ ] Licenses for third-party dependencies are compatible.
- [ ] Security and privacy requirements are documented.

## Risks and unknowns

| Risk/unknown | Impact | Mitigation | Owner |
| --- | --- | --- | --- |
|  |  |  |  |

## Delivery plan

1. Milestone 1:
2. Milestone 2:
3. Milestone 3:

## Definition of done

- [ ] Report and blueprint reviewed.
- [ ] Prototype runs locally with documented commands.
- [ ] Type checks, tests, and builds pass.
- [ ] No secrets or copied assets in the repository.
- [ ] Handover notes are complete.
