from fastapi.testclient import TestClient

from hello.main import app


def test_hello() -> None:
    response = TestClient(app).get("/", params={"name": "multicz"})
    assert response.status_code == 200
    assert "multicz" in response.json()["message"]
