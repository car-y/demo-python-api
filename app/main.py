from fastapi import FastAPI
from app.database import engine, Base
from app.routers import users

Base.metadata.create_all(bind=engine)

app = FastAPI(
    title="User Directory API",
    description="Demo REST API for managing a user directory",
    version="1.0.0",
)

app.include_router(users.router)


@app.get("/health")
def health_check():
    return {"status": "ok"}
