# DSA Tracker API Documentation

## Base URL
- Development: `http://localhost:5000`
- Production: `https://yourdomain.com`

## Endpoints

### Page Routes

#### GET /
Home page with all tracked questions and progress summary.

**Response**: HTML page with:
- All tracked questions
- Progress metrics (total, solved, review, todo)
- Featured unsolved questions
- AI suggestion form

---

#### GET /question/<question_id>
View individual question details with AI recommendations.

**Parameters**:
- `question_id` (integer) - Question ID

**Response**: HTML page with:
- Question details (title, topic, difficulty, tags, code, notes, status)
- 6 similar recommended questions
- Options to edit/delete

---

### API Endpoints (JSON)

#### POST /add
Create a new DSA question.

**Content-Type**: `application/x-www-form-urlencoded`

**Form Data**:
```
title: string (required)
topic: string (default: "General")
difficulty: string (default: "Medium") - "Easy", "Medium", "Hard"
tags: string (comma-separated)
status: string (default: "todo") - "todo", "review", "done"
code: string
notes: string
```

**Response**: Redirects to home page

---

#### POST /update_status/<question_id>
Update question status.

**Content-Type**: `application/x-www-form-urlencoded`

**Form Data**:
```
status: string - "todo", "review", "done"
```

**Response**:
```json
{
  "success": true,
  "status": "done"
}
```

---

#### POST /suggestions
Generate AI-powered question suggestions.

**Content-Type**: `application/json`

**Body**:
```json
{
  "topic": "string (optional)",
  "tags": "string (comma-separated, optional)",
  "difficulty": "string (optional) - Easy, Medium, Hard"
}
```

**Response**:
```json
[
  {
    "title": "Hard Graph problem",
    "topic": "Graph",
    "difficulty": "Hard",
    "tags": "dfs, bfs, generated"
  },
  ...
]
```

**Note**: Returns up to 6 suggestions. Uses OpenAI if API key is configured, otherwise local generation.

---

#### POST /save_suggestion
Save an AI-generated suggestion as a new question.

**Content-Type**: `application/json`

**Body**:
```json
{
  "title": "string (required)",
  "topic": "string (optional)",
  "difficulty": "string (optional)",
  "tags": "string (optional)"
}
```

**Response**:
```json
{
  "success": true,
  "id": 42
}
```

**Error Responses**:
```json
{
  "success": false,
  "message": "Title is required."
}
```

```json
{
  "success": false,
  "message": "This question already exists."
}
```

---

## Data Models

### Question
```
{
  "id": integer,
  "title": string,
  "difficulty": string ("Easy", "Medium", "Hard"),
  "topic": string,
  "tags": string (comma-separated),
  "status": string ("todo", "review", "done"),
  "code": string,
  "notes": string,
  "solved": boolean
}
```

### Progress Summary
```
{
  "total": integer,
  "solved": integer,
  "review": integer,
  "todo": integer,
  "percent": integer (0-100)
}
```

---

## Error Handling

### 404 Not Found
Question with given ID doesn't exist.

**Response**: 404.html error page

### 400 Bad Request
Required parameters are missing or invalid.

**Response**:
```json
{
  "success": false,
  "message": "Error description"
}
```

### 500 Internal Server Error
Unexpected server error.

**Response**:
```json
{
  "error": "Internal server error"
}
```

---

## Examples

### Create a Question
```bash
curl -X POST http://localhost:5000/add \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "title=Two Sum&topic=Array&difficulty=Easy&tags=hash map&status=todo"
```

### Get Suggestions
```bash
curl -X POST http://localhost:5000/suggestions \
  -H "Content-Type: application/json" \
  -d '{"topic":"Tree","difficulty":"Hard","tags":"recursion"}'
```

### Save Suggestion
```bash
curl -X POST http://localhost:5000/save_suggestion \
  -H "Content-Type: application/json" \
  -d '{"title":"Binary Search Problem","topic":"Array","difficulty":"Medium","tags":"binary search"}'
```

### Update Status
```bash
curl -X POST http://localhost:5000/update_status/1 \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "status=done"
```

---

## Rate Limiting

Currently no rate limiting is implemented. For production deployment with heavy usage, consider adding:
- Flask-Limiter for API endpoints
- Redis for session management
- Database connection pooling

---

## CORS

The application enables CORS for `/api/*` endpoints. All other endpoints follow same-origin policy.

**Allowed Origins**: All (`*`)

---

## Authentication

Currently, the application has no authentication. For production, consider adding:
- User login/registration
- JWT tokens
- Database user tables
- Session management

---

## Performance Tips

1. Questions are ordered by ID descending (newest first)
2. Recommendations limited to 6 per question
3. AI suggestions limited to 6 per request
4. Database queries use SQLAlchemy ORM with efficient filtering

---

## Versioning

Current API version: 1.0

No versioning prefix is used. Future breaking changes will be made with `/api/v2` prefix.
