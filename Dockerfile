# Simple Flask app Dockerfile
FROM python:3.11-slim

WORKDIR /app

# Install runtime deps
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Copy source code
COPY app.py ./

EXPOSE 5000

# Use gunicorn for production serving
CMD ["gunicorn", "-b", "0.0.0.0:5000", "app:app"]