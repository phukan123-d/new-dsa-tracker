web: cd dsa-tracker && gunicorn --workers 4 --worker-class sync --bind 0.0.0.0:$PORT --timeout 120 wsgi:app
release: cd dsa-tracker && python -c "from app import app, db; app.app_context().push(); db.create_all()"
