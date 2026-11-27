import { useEffect, useState } from "react"

type Health = {
  status: string
  service: string
  version: string
  time: string
}

const stages = [
  {
    id: "01",
    title: "Scope & authorization",
    body: "Record the target, ownership, allowed actions, and legal constraints before any capture."
  },
  {
    id: "02",
    title: "Observe with REA",
    body: "Map pages, capture flows, inspect bundles, and keep evidence for every claim."
  },
  {
    id: "03",
    title: "Blueprint",
    body: "Translate evidence into pages, modules, data flows, integration points, and risks."
  },
  {
    id: "04",
    title: "Clean-room build",
    body: "Implement original UI and content in React, Node.js, and Python. Never copy assets."
  }
]

export default function App() {
  const [health, setHealth] = useState<Health | null>(null)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    let cancelled = false

    fetch("/api/health")
      .then((response) => {
        if (!response.ok) {
          throw new Error(`API returned ${response.status}`)
        }
        return response.json() as Promise<Health>
      })
      .then((data) => {
        if (!cancelled) setHealth(data)
      })
      .catch((cause: unknown) => {
        if (!cancelled) setError(cause instanceof Error ? cause.message : String(cause))
      })

    return () => {
      cancelled = true
    }
  }, [])

  const apiState = error ? `offline (${error})` : health ? `${health.status} · v${health.version}` : "checking…"

  return (
    <main className="shell">
      <header className="hero">
        <p className="eyebrow">REA · Clean-room programme</p>
        <h1>Blueprint Workbench</h1>
        <p className="lede">
          A starter environment for lawful reverse engineering, evidence-backed
          architecture, and an original reimplementation with React, Node.js, and
          Python.
        </p>
        <div className="status" data-state={error ? "bad" : health ? "good" : "waiting"}>
          <span className="dot" />
          Node API: {apiState}
        </div>
      </header>

      <section className="grid" aria-label="Workflow stages">
        {stages.map((stage) => (
          <article className="card" key={stage.id}>
            <span className="card-id">{stage.id}</span>
            <h2>{stage.title}</h2>
            <p>{stage.body}</p>
          </article>
        ))}
      </section>

      <section className="panel">
        <div>
          <h2>Next actions</h2>
          <ol>
            <li>Read <code>AGENTS.md</code> and fill in <code>docs/00-legal-and-scope.md</code>.</li>
            <li>Run <code>/reverse-engineer &lt;target-url&gt;</code> in OpenCode Web.</li>
            <li>Review the report and blueprint, then replace this starter UI with original work.</li>
          </ol>
        </div>
        <div className="stack">
          <h2>Stack</h2>
          <ul>
            <li>React + Vite + TypeScript</li>
            <li>Node.js + Express + TypeScript</li>
            <li>Python + FastAPI + Pydantic</li>
            <li>REA MCP + Chromium</li>
          </ul>
        </div>
      </section>

      <footer>
        <span>Clean-room rule: behaviour may be learned, assets and proprietary content may not be copied.</span>
      </footer>
    </main>
  )
}
