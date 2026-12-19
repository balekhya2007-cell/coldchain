# ColdChain — Cold Storage Management

Full-stack cold storage management app with a React + Vite + Tailwind CSS frontend and a FastAPI + SQLAlchemy 2.0 backend.

## Running Locally

### 1. Backend (port 8000)
```bash
cd backend
cp .env.example .env
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
alembic upgrade head
python seed.py
uvicorn app.main:app --reload --port 8000
```
Seeded logins:
- **Manager**: `manager@coldchain.in` / `Manager@123`
- **Farmer**: `ramesh@coldchain.in` / `Farmer@123`

### 2. Frontend (port 5173)
```bash
cd /Users/kattavenkatesh/coldchain
cp .env.example .env
npm install
npm run dev
```

## Environment Variables (Frontend `.env`)

- `VITE_API_URL` (default: `http://localhost:8000`) — Base URL of the FastAPI backend.
- `VITE_USE_MOCK` (default: `false`) — When `true`, all services return local mock data from `src/data/` instead of calling the API.

## Known Gaps / Missing Endpoints

- **Farmer profile & language update**: Changing the preferred language updates `localStorage` in the browser; the backend does not yet have a `PATCH /farmer/profile` endpoint to persist `preferred_language`.
- **Monthly revenue history**: `GET /reports/revenue-history` is not yet implemented on the backend, so the Reports revenue bar chart uses sample data from `src/data/mockData.js`.
- **Heatmap snapshot images**: Seeded heatmap rows store `image_path` strings without real PNG files yet, so the UI renders the floorplan placeholder overlay with live stats JSON from `GET /heatmaps`.
- **Token storage**: JWT access/refresh tokens are currently stored in `localStorage` via `src/services/authStorage.js` so they can be migrated to `httpOnly` cookies later without changing callers.
