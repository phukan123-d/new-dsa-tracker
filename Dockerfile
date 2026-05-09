FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends postgresql-client && rm -rf /var/lib/apt/lists/*

COPY dsa-tracker/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY dsa-tracker/ dsa-tracker/
COPY wsgi.py .

EXPOSE 5000

CMD ["gunicorn", "--workers=4", "--bind=0.0.0.0:5000", "--timeout=120", "dsa-tracker/wsgi:app"]
