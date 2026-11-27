from datetime import UTC, datetime

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field

app = FastAPI(
    title="REA Analysis Service",
    version="0.1.0",
    description="Starter service for clean-room analysis artifacts and blueprint metadata.",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://127.0.0.1:5173", "http://localhost:5173"],
    allow_methods=["*"],
    allow_headers=["*"],
)


class Health(BaseModel):
    status: str
    service: str
    version: str
    time: datetime


class ScopeRequest(BaseModel):
    target: str = Field(min_length=1, max_length=2048)
    authorized: bool = False


class ScopeResponse(BaseModel):
    accepted: bool
    target: str
    next_steps: list[str]


@app.get("/health", response_model=Health)
@app.get("/api/health", response_model=Health, include_in_schema=False)
def health() -> Health:
    return Health(
        status="ok",
        service="rea-analysis-service",
        version="0.1.0",
        time=datetime.now(UTC),
    )


@app.post("/api/scope", response_model=ScopeResponse)
def record_scope(request: ScopeRequest) -> ScopeResponse:
    if not request.authorized:
        return ScopeResponse(
            accepted=False,
            target=request.target,
            next_steps=[
                "Obtain written authorization or confirm ownership before collecting evidence.",
                "Record the allowed pages, rate limits, and prohibited actions in "
                "docs/00-legal-and-scope.md.",
            ],
        )

    return ScopeResponse(
        accepted=True,
        target=request.target,
        next_steps=[
            "Map the target with REA browser tools and save evidence under docs/evidence/.",
            "Write the page-by-page analysis report and the clean-room blueprint.",
            "Implement original UI and content in apps/web, apps/api, and services/analysis.",
        ],
    )
