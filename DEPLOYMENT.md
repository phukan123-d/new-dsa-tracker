docker-compose up# DSA Tracker - Deployment Guide

A production-ready Flask application for tracking Data Structures and Algorithms practice questions with AI-powered suggestions.

## Features

- **Track DSA Questions**: Save solved questions with code, notes, and difficulty levels
- **AI Suggestions**: Generate personalized problem recommendations based on topic, difficulty, and tags
- **Progress Tracking**: Monitor your solving progress with visual analytics
- **Dark Theme UI**: Netflix-style interface with smooth animations

## Local Development

### Prerequisites
- Python 3.8+
- pip or pip3

### Setup

1. **Clone the repository**
```bash
git clone <repository-url>
cd shop
```

2. **Create a virtual environment**
```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

3. **Install dependencies**
```bash
pip install -r dsa-tracker/requirements.txt
```

4. **Configure environment variables**
```bash
cp .env.example .env
# Edit .env with your settings
```

5. **Run the application**
```bash
cd dsa-tracker
python app.py
```

The app will be available at `http://localhost:5000`

## Production Deployment

### Option 1: Heroku Deployment

1. **Install Heroku CLI**
```bash
# Download from https://devcenter.heroku.com/articles/heroku-cli
```

2. **Create a new Heroku app**
```bash
heroku create your-app-name
```

3. **Add PostgreSQL (optional but recommended)**
```bash
heroku addons:create heroku-postgresql:hobby-dev
```

4. **Set environment variables**
```bash
heroku config:set FLASK_ENV=production
heroku config:set SECRET_KEY=$(python -c 'import os; print(os.urandom(24).hex())')
heroku config:set OPENAI_API_KEY=your-key-here  # Optional
```

5. **Deploy**
```bash
git push heroku main
# or: git push heroku master (depending on your branch)
```

6. **Initialize database**
```bash
heroku run python -c "from app import app, db; app.app_context().push(); db.create_all()"
```

### Option 2: Docker Deployment

Create a `Dockerfile`:
```dockerfile
FROM python:3.11-slim

WORKDIR /app

COPY dsa-tracker/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY dsa-tracker/ .

ENV FLASK_ENV=production
EXPOSE 5000

CMD ["gunicorn", "--workers", "4", "--worker-class", "sync", "--bind", "0.0.0.0:5000", "--timeout", "120", "wsgi:app"]
```

Build and run:
```bash
docker build -t dsa-tracker .
docker run -p 5000:5000 -e SECRET_KEY=your-secret-key dsa-tracker
```

### Option 3: Traditional VPS/Server

1. **SSH into your server**
2. **Install Python and pip**
3. **Clone repository and setup virtual environment**
4. **Install gunicorn**
```bash
pip install gunicorn
```

5. **Run with gunicorn**
```bash
cd dsa-tracker
gunicorn --workers 4 --worker-class sync --bind 0.0.0.0:5000 --timeout 120 wsgi:app
```

6. **Setup Nginx as reverse proxy** (recommended)

```nginx
server {
    listen 80;
    server_name yourdomain.com;

    location / {
        proxy_pass http://127.0.0.1:5000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `FLASK_ENV` | Environment mode | `development` |
| `SECRET_KEY` | Flask secret key | Random (must set in production) |
| `DATABASE_URL` | Database connection string | SQLite (database.db) |
| `OPENAI_API_KEY` | OpenAI API key for AI suggestions | Optional |
| `OPENAI_MODEL` | OpenAI model to use | `gpt-3.5-turbo` |
| `PORT` | Port to run server on | `5000` |

## Database

### SQLite (Development)
By default, the app uses SQLite with database file at `instance/database.db`

### PostgreSQL (Production - Recommended)
Set `DATABASE_URL` environment variable:
```
postgresql://username:password@host:port/dbname
```

## Security

The application includes:
- ✅ CORS headers for public API access
- ✅ Security headers (X-Content-Type-Options, X-Frame-Options, X-XSS-Protection)
- ✅ HTTPS enforcement in production
- ✅ Secure session cookies
- ✅ Input validation and sanitization

## API Endpoints

### Frontend Routes
- `GET /` - Home page with question list and progress
- `GET /question/<id>` - View individual question with suggestions
- `POST /add` - Add new question
- `POST /update_status/<id>` - Update question status
- `POST /save_suggestion` - Save AI-generated suggestion
- `POST /suggestions` - Get AI suggestions

## Performance Optimization

- Static files are cached with 1-year expiration
- Database queries are optimized
- Gunicorn configured with 4 workers for concurrent requests
- Session-based architecture for scalability

## Monitoring & Logging

The app logs all requests and errors to stdout/stderr. In production, integrate with:
- Datadog
- New Relic
- Sentry (error tracking)
- CloudWatch

## Support & Issues

For issues or feature requests, please create an issue in the repository.

## License

MIT License
