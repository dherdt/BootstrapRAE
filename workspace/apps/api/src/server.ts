import cors from "cors"
import express from "express"
import { pathToFileURL } from "node:url"
import { buildBlueprint } from "./blueprint"

const app = express()
const port = Number(process.env.PORT ?? 3001)

app.use(cors())
app.use(express.json({ limit: "1mb" }))

app.get("/api/health", (_request, response) => {
  response.json({
    status: "ok",
    service: "rea-blueprint-api",
    version: "0.1.0",
    time: new Date().toISOString()
  })
})

app.get("/api/blueprint", (_request, response) => {
  response.json(buildBlueprint("not-configured"))
})

app.post("/api/blueprint", (request, response) => {
  const target = typeof request.body?.target === "string" ? request.body.target.trim() : ""

  if (target.length === 0) {
    response.status(400).json({ error: "target is required" })
    return
  }

  response.json(buildBlueprint(target))
})

app.use((_request, response) => {
  response.status(404).json({ error: "not found" })
})

const entry = process.argv[1]
const isMain = entry !== undefined && import.meta.url === pathToFileURL(entry).href

if (isMain) {
  app.listen(port, "0.0.0.0", () => {
    console.log(`API listening on http://0.0.0.0:${port}`)
  })
}

export { app }
