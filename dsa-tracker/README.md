# DSA Tracker - Production Ready

A production-ready Flask application for tracking Data Structures and Algorithms practice questions with AI-powered recommendations and a Netflix-inspired UI.

## Features

✨ **Smart Tracking**
- Track DSA problems with title, topic, difficulty, tags, code, and detailed notes
- Mark problems as solved and track your progress
- Visual progress dashboard with completion metrics

🤖 **AI Integration**
- External AI backend support for generating new DSA question ideas with OpenAI
- AI-generated question suggestions based on topic, tags, and difficulty
- Smart recommendations based on topic, difficulty, and shared tags

🎨 **Premium UI/UX**
- Netflix-like dark theme with animated cards and smooth transitions
- Responsive design that works on desktop and mobile
- Polished hover effects and visual feedback

🔒 **Production Ready**
- Environment-based configuration (dev/prod/test)
- Security headers and CORS support
- Database support for SQLite and PostgreSQL
- Error handling and logging
- Gunicorn WSGI server configuration
- One-click deployment to Heroku, Docker, or traditional servers

## Quick Start - Development

1. Install dependencies:
```bash
pip install -r requirements.txt
```

2. Run the app:
```bash
python app.py
```

3. Open `http://127.0.0.1:5000`

## Deployment

For production deployment instructions, see [DEPLOYMENT.md](../DEPLOYMENT.md)

### Quick Deploy to Heroku
```bash
heroku create your-app-name
heroku config:set FLASK_ENV=production SECRET_KEY=$(python -c 'import os; print(os.urandom(24).hex())')
git push heroku main
```

## Configuration

Set environment variables in `.env` file:
```
FLASK_ENV=production
SECRET_KEY=your-secret-key
OPENAI_API_KEY=your-openai-key  # Optional
DATABASE_URL=postgresql://...    # Optional (uses SQLite by default)
```

See [.env.example](../.env.example) for all available options.

## Usage

1. **Add Problems**: Use the form to add new DSA problems
2. **View Details**: Click on problem cards to see full details and similar suggestions
3. **Mark Solved**: Update problem status as you solve them
4. **Generate Ideas**: Use AI to generate new problem suggestions based on topics and difficulty

## File Structure

```
dsa-tracker/
├── app.py                 # Main application
├── config.py             # Configuration management
├── wsgi.py               # Production WSGI entry point
├── requirements.txt      # Python dependencies
├── templates/
│   ├── index.html       # Home page
│   ├── question.html    # Question detail page
│   └── 404.html         # Error page
└── static/
    ├── css/
    │   └── style.css    # Styling
    └── js/
        └── app.js       # Frontend logic
```

## Database

- **Development**: SQLite at `instance/database.db`
- **Production**: PostgreSQL (recommended) or SQLite

## API Integration

The app includes OpenAI API integration for generating smart question suggestions. Set `OPENAI_API_KEY` environment variable to enable this feature.

## Security

✅ CORS headers for public API
✅ Security headers (X-Content-Type-Options, X-Frame-Options, X-XSS-Protection)
✅ HTTPS enforcement in production
✅ Secure session cookies
✅ Input validation and error handling

## Performance

- Static assets cached with 1-year expiration
- Optimized database queries
- Gunicorn configured with 4 workers
- Support for horizontal scaling

## Support

For issues or feature requests, please refer to the main repository.
