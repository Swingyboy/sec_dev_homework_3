from fastapi import FastAPI, Request
from pydantic import BaseModel
app = FastAPI()


class UserResponse(BaseModel):
    id: int
    name: str


class LoginRequest(BaseModel):
    username: str
    password: str


class LoginResponse(BaseModel):
    status: str


@app.get("/user", response_model=UserResponse)
def get_user(id: int) -> UserResponse:
    return UserResponse(id=id, name="Alice")


@app.post("/login", response_model=LoginResponse)
def login(data: LoginRequest) -> LoginResponse:
    if data.password == "secret":
        return LoginResponse(status="ok")
    return LoginResponse(status="fail")


@app.get("/health")
def health():
    return {"status": "ok"}


@app.get("/ready")
def ready():
    return {"status": "ready"}