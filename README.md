# User Directory API

A demo REST API for managing a user directory, built with FastAPI, SQLAlchemy, and SQLite.

## Stack

- **FastAPI** — API framework
- **SQLAlchemy** — ORM
- **SQLite** — database (file-based, no separate server needed)
- **Pydantic** — request/response validation
- **Uvicorn** — ASGI server

## Running the API

**With Docker (recommended):**

```bash
docker compose up --build
```

**Locally:**

```bash
pip install -r requirements.txt
uvicorn app.main:app --reload
```

The API starts on `http://localhost:8000`. Interactive docs are available at `http://localhost:8000/docs`.

## Endpoints

| Method | Path | Description |
|--------|------|-------------|
| `GET` | `/users/` | List all users |
| `GET` | `/users/{id}` | Get a user by ID |
| `POST` | `/users/` | Create a user |
| `DELETE` | `/users/{id}` | Delete a user |
| `GET` | `/health` | Health check |

### User fields

| Field | Type | Notes |
|-------|------|-------|
| `username` | string | unique, max 50 chars |
| `email` | string | unique, valid email |
| `first_name` | string | max 100 chars |
| `surname` | string | max 100 chars |

## Test Script

`test_api.sh` is a curl-based script for exercising the API from the command line.

```bash
chmod +x test_api.sh
```

The default base URL is `http://localhost:8000`. Override it with `--base-url` or the `BASE_URL` environment variable.

### Create a user

```bash
./test_api.sh create \
  --username jdoe \
  --email john@example.com \
  --first-name John \
  --surname Doe
```

### Get a user by ID

```bash
./test_api.sh get --id 1
```

### Get all users

```bash
./test_api.sh get-all
```

### Delete a user

```bash
./test_api.sh delete --id 1
```

### Custom base URL

```bash
./test_api.sh get-all --base-url http://my-server:8000
# or
BASE_URL=http://my-server:8000 ./test_api.sh get-all
```
# Swagger
http://localhost:8000/docs