# =====================================================
# RENDER DEPLOYMENT GUIDE
# =====================================================
# Step-by-step guide to deploy on Render
# =====================================================

## PREREQUISITES

1. Render account (https://render.com)
2. Supabase account (https://supabase.com)
3. OpenAI API key (https://platform.openai.com)
4. Google Cloud account (for Calendar API)

---

## STEP 1: SUPABASE SETUP

### 1.1 Create Supabase Project

1. Go to https://supabase.com
2. Click "New Project"
3. Name: `dental-clinic`
4. Database Password: (save this securely)
5. Region: Choose closest to your users
6. Click "Create new project"

### 1.2 Run Database Schema

1. Go to SQL Editor in Supabase dashboard
2. Copy contents from `supabase-schema.sql`
3. Click "Run" to execute
4. Verify tables are created

### 1.3 Get Credentials

1. Go to Settings → API
2. Copy:
   - Project URL
   - Anon Key
   - Service Role Key

### 1.4 Create Database Webhooks

For each webhook:
1. Go to Database → Webhooks
2. Click "Create webhook"
3. Configure:
   - Name: `new-appointment`
   - Table: `appointments`
   - Events: INSERT
   - Type: HTTP Request
   - Method: POST
   - URL: `https://dental-n8n.onrender.com/webhook/new-appointment`

Repeat for:
- `appointment-update` (UPDATE on appointments)
- `new-patient` (INSERT on patients)

---

## STEP 2: RENDER - N8N DEPLOYMENT

### 2.1 Create n8n Web Service

1. Go to Render dashboard
2. Click "New" → "Web Service"
3. Select "Existing Image"
4. Image URL: `docker.io/n8nio/n8n:latest`
5. Name: `dental-n8n`
6. Region: Frankfurt (or closest)
7. Instance Type: Starter ($7/month)

### 2.2 Configure n8n

1. Add Disk:
   - Name: `n8n-data`
   - Mount Path: `/home/node/.n8n`
   - Size: 1 GB

2. Add Environment Variables:

```
N8N_HOST=dental-n8n.onrender.com
N8N_PROTOCOL=https
N8N_PORT=5678
WEBHOOK_URL=https://dental-n8n.onrender.com/
GENERIC_TIMEZONE=Asia/Muscat
DB_TYPE=postgresdb
DB_POSTGRESDB_HOST=db.xxxxx.supabase.co
DB_POSTGRESDB_PORT=5432
DB_POSTGRESDB_DATABASE=postgres
DB_POSTGRESDB_USER=postgres
DB_POSTGRESDB_PASSWORD=your-supabase-db-password
N8N_ENCRYPTION_KEY=generate-random-32-chars
EXECUTIONS_DATA_PRUNE=true
EXECUTIONS_DATA_MAX_AGE=168
```

3. Click "Create Web Service"

### 2.3 Access n8n

1. Wait for deployment (3-4 minutes)
2. Access at: `https://dental-n8n.onrender.com`
3. Create owner account
4. Test webhook endpoint

---

## STEP 3: RENDER - EVOLUTION API DEPLOYMENT

### 3.1 Create Evolution API Web Service

1. Go to Render dashboard
2. Click "New" → "Web Service"
3. Select "Existing Image"
4. Image URL: `evoapicloud/evolution-api:latest`
5. Name: `dental-whatsapp`
6. Region: Same as n8n
7. Instance Type: Starter ($7/month)

### 3.2 Configure Evolution API

1. Add Disk:
   - Name: `evolution-data`
   - Mount Path: `/evolution/instances`
   - Size: 1 GB

2. Add Environment Variables:

```
SERVER_URL=https://dental-whatsapp.onrender.com
AUTHENTICATION_API_KEY=generate-random-api-key
DATABASE_ENABLED=true
DATABASE_PROVIDER=postgresql
DATABASE_CONNECTION_URI=postgresql://postgres.xxxxx:password@aws-0-region.pooler.supabase.com:6543/postgres?pgbouncer=true
DATABASE_SAVE_DATA_INSTANCE=true
DATABASE_SAVE_DATA_NEW_MESSAGE=true
DATABASE_SAVE_DATA_CONTACTS=true
DATABASE_SAVE_DATA_CHATS=true
CACHE_REDIS_ENABLED=false
DEL_INSTANCE=false
```

3. Click "Create Web Service"

### 3.3 Connect WhatsApp

1. Access Evolution API dashboard at: `https://dental-whatsapp.onrender.com`
2. Click "New Instance"
3. Name: `dental-clinic`
4. Scan QR code with WhatsApp
5. Test sending a message

### 3.4 Configure Webhook to n8n

1. In Evolution API dashboard
2. Go to Instance Settings → Webhook
3. Set URL: `https://dental-n8n.onrender.com/webhook/whatsapp`
4. Enable: messages, connections, etc.

---

## STEP 4: OPENAI SETUP

### 4.1 Get API Key

1. Go to https://platform.openai.com
2. Create account or login
3. Go to API Keys
4. Create new key
5. Save securely

### 4.2 Add to n8n

1. In n8n, go to Credentials
2. Add OpenAI credential
3. Paste API key

---

## STEP 5: GOOGLE CALENDAR SETUP

### 5.1 Create Service Account

1. Go to Google Cloud Console
2. Create new project
3. Enable Google Calendar API
4. Create Service Account
5. Generate JSON key
6. Save as `google-service-account.json`

### 5.2 Share Calendar

1. Open Google Calendar
2. Go to calendar settings
3. Share with service account email
4. Give "Make changes to events" permission

### 5.3 Add to n8n

1. In n8n, go to Credentials
2. Add Google Calendar credential
3. Upload service account JSON

---

## STEP 6: TEST THE SYSTEM

### 6.1 Test WhatsApp Flow

1. Send test message to WhatsApp number
2. Check n8n execution logs
3. Verify appointment created in Supabase
4. Verify confirmation message sent

### 6.2 Test Reminder Flow

1. Create appointment for tomorrow
2. Wait for cron trigger
3. Check if reminder sent

### 6.3 Test Follow-up Flow

1. Create appointment for 2 days ago (backdate)
2. Wait for cron trigger
3. Check if follow-up sent

---

## TROUBLESHOOTING

### n8n Webhook Not Working

1. Check webhook URL is correct
2. Check n8n service is running
3. Check Render logs for errors
4. Verify WEBHOOK_URL env var

### Evolution API Not Connecting

1. Check QR code is still valid
2. Check WhatsApp is connected
3. Check webhook URL
4. Check Render logs

### Supabase Connection Issues

1. Check connection string
2. Check if IP is allowed
3. Check if database is running
4. Check credentials

---

## COST SUMMARY

| Service | Plan | Cost |
|---------|------|------|
| Supabase | Free | $0 |
| Render n8n | Starter | $7/month |
| Render Evolution | Starter | $7/month |
| OpenAI | Pay-as-you-go | ~$5-10 |
| **TOTAL** | | **~$14-17/month** |

---

## NEXT STEPS

After deployment:
1. Import n8n workflows
2. Configure Google Calendar
3. Test end-to-end
4. Run demo
