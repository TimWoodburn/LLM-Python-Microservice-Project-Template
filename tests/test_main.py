import pytest
from fastapi.testclient import TestClient

from app.main import app


@pytest.fixture
def client():
    return TestClient(app)


def test_health_check(client):
    response = client.get("/api/v1/health")
    assert response.status_code == 200
    assert response.json() == {"status": "ok", "service": "LLM-Python-Microservice"}


def test_metadata(client):
    response = client.get("/api/v1/meta")
    assert response.status_code == 200
    data = response.json()
    assert data["name"] == "LLM-Python-Microservice"
    assert "version" in data
    assert data["api_prefix"] == "/api/v1"
