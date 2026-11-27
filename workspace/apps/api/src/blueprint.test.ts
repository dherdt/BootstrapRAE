import { describe, expect, it } from "vitest"
import { buildBlueprint } from "./blueprint"

describe("buildBlueprint", () => {
  it("keeps the target and produces all workflow stages", () => {
    const blueprint = buildBlueprint("https://example.com")

    expect(blueprint.target).toBe("https://example.com")
    expect(blueprint.stages).toHaveLength(4)
    expect(blueprint.stack.frontend).toContain("React")
    expect(blueprint.stack.backend).toContain("Node.js")
    expect(blueprint.stack.analysis).toContain("Python")
  })

  it("states the clean-room guardrails", () => {
    const blueprint = buildBlueprint("https://example.com")
    const text = blueprint.guardrails.join(" ").toLowerCase()

    expect(text).toContain("authorised")
    expect(text).toContain("do not copy")
  })
})
