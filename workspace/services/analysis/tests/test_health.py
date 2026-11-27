from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_health() -> None:
    response = client.get("/health")

    assert response.status_code == 200
    body = response.json()
    assert body["status"] == "ok"
    assert body["service"] == "rea-analysis-service"


def test_scope_requires_authorization() -> None:
    response = client.post(
        "/api/scope",
        json={"target": "https://example.com", "authorized": False},
    )

    assert response.status_code == 200
    body = response.json()
    assert body["accepted"] is False
    assert any("authorization" in step.lower() for step in body["next_steps"])


def test_scope_accepts_authorized_target() -> None:
    response = client.post(
        "/api/scope",
        json={"target": "https://example.com", "authorized": True},
    )

    assert response.status_code == 200
    assert response.json()["accepted"] is True
