"""
WSGI entry point for production deployment.
Use with gunicorn: gunicorn wsgi:app
"""
import os
import sys
from pathlib import Path

# Add the project directory to the Python path
sys.path.insert(0, str(Path(__file__).parent))

from app import app

if __name__ == '__main__':
    app.run()
