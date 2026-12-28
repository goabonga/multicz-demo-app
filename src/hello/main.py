from fastapi import FastAPI

app = FastAPI()


@app.get("/")
def hello(name: str = "world") -> dict[str, str]:
    return {"message": f"Hello there, {name}"}
