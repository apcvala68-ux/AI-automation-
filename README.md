# Dental Clinic AI Automation

WhatsApp AI receptionist for dental clinics using Evolution API + n8n + Supabase + OpenAI.

## Architecture

```
WhatsApp → Evolution API → n8n → OpenAI GPT-4o → Supabase → Google Calendar
```

## Services

| Service | Purpose | Port |
|---------|---------|------|
| n8n | Workflow automation | 5678 |
| Evolution API | WhatsApp integration | 8080 |

## Deployment

### Render (Recommended)
1. Push this repo to GitHub
2. Create two Web Services on Render
3. Use Docker images directly

### Docker Compose (Local)
```bash
docker-compose up -d
```

## Environment Variables

See `.env.example` for required configuration.

## Database

Run `supabase-schema.sql` in Supabase SQL Editor to set up tables.
