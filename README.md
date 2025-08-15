# Simple Flask App (Dockerized)

A tiny Flask API that returns a JSON message. Packaged with a Dockerfile so you can run it as a container, and a minimal GitHub Actions workflow that builds the image on every push.

## 🧱 Project Structure
```
.
├── app.py
├── requirements.txt
├── Dockerfile
└── .github/workflows/docker-build.yml
```

## ▶️ Run Locally (without Docker)
```bash
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\Scripts\activate
pip install -r requirements.txt
python app.py
# Open http://127.0.0.1:5000
```

## 🐳 Build & Run with Docker
```bash
# Build image (replace seny2022 with your Docker Hub username if you want to push later)
docker build -t simple-flask-docker:latest .

# Run container
docker run -p 5000:5000 simple-flask-docker:latest
# Open http://127.0.0.1:5000
```

## ♻️ GitHub Actions (CI)
- Workflow builds the Docker image on push to `main` or any pull request.
- It doesn't push to any registry by default (safe for public forks). You can enable pushing later.

## ✅ API
- `GET /` → `{ "message": "Hello from Docker!" }`

---
Made with ❤️ for learning DevOps basics.