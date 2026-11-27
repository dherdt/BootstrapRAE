export type BlueprintStage = {
  id: string
  title: string
  summary: string
  outputs: string[]
}

export type Blueprint = {
  target: string
  generatedAt: string
  stages: BlueprintStage[]
  stack: {
    frontend: string
    backend: string
    analysis: string
    tools: string
  }
  guardrails: string[]
}

export function buildBlueprint(target: string): Blueprint {
  return {
    target,
    generatedAt: new Date().toISOString(),
    stages: [
      {
        id: "scope",
        title: "Scope and authorization",
        summary:
          "Confirm ownership or written permission, allowed pages, rate limits, and the legal boundary.",
        outputs: ["docs/00-legal-and-scope.md"]
      },
      {
        id: "evidence",
        title: "Evidence collection",
        summary:
          "Capture pages, flows, API traffic, and bundles with REA. Record the tool, time, and limitation for every claim.",
        outputs: ["docs/evidence/", "docs/01-analysis-report.md"]
      },
      {
        id: "blueprint",
        title: "Architecture blueprint",
        summary:
          "Derive pages, modules, data flows, integration points, and risks without copying proprietary material.",
        outputs: ["docs/02-blueprint.md"]
      },
      {
        id: "prototype",
        title: "Clean-room prototype",
        summary:
          "Implement original UI and content in the React, Node.js, and Python workspace, then verify it.",
        outputs: ["apps/web", "apps/api", "services/analysis"]
      }
    ],
    stack: {
      frontend: "React + Vite + TypeScript",
      backend: "Node.js + Express + TypeScript",
      analysis: "Python + FastAPI + Pydantic",
      tools: "REA MCP + Chromium + OpenCode Web"
    },
    guardrails: [
      "Analyse only targets you own or are authorised to examine.",
      "Do not bypass authentication, paywalls, or access controls.",
      "Do not copy source code, text, images, fonts, or other proprietary assets.",
      "Prefer behaviour, contracts, and architecture; design original UI and content.",
      "Record uncertainty and limitations instead of presenting guesses as facts."
    ]
  }
}
