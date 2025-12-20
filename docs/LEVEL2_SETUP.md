# Level 2 Setup Guide - ATS Automation

This guide will walk you through setting up the full Level 2 ATS system with automation features including:
- ✅ Public form for applicants to self-submit applications
- ✅ Automated email notifications (SendGrid)
- ✅ Slack notifications for the recruitment team
- ✅ Complete Docker setup for easy deployment

## Table of Contents
1. [Prerequisites](#prerequisites)
2. [Quick Start](#quick-start)
3. [Configuration](#configuration)
4. [NocoDB Setup](#nocodb-setup)
5. [SendGrid Configuration](#sendgrid-configuration)
6. [Slack Configuration](#slack-configuration)
7. [Testing](#testing)
8. [Troubleshooting](#troubleshooting)

---

## Prerequisites

### Required Software
- **Docker Desktop** (v20.10+)
- **Docker Compose** (v2.0+)
- **Git**

### Required Accounts (Free Tier Available)
- **SendGrid Account** - For email automation
  - Sign up: https://signup.sendgrid.com/
  - Free tier: 100 emails/day
- **Slack Workspace** - For team notifications
  - Create workspace: https://slack.com/get-started
  - Free tier: Unlimited messages

### Recommended
- **Web browser** (Chrome, Firefox, Safari)
- **Email client** for testing

---

## Quick Start

### 1. Clone the Repository
```bash
git clone <your-repo-url>
cd Applicant-Tracking-System---ATS
```

### 2. Configure Environment Variables
```bash
# Copy the example env file
cp .env.example .env

# Edit .env file with your credentials
nano .env  # or use your preferred editor
```

**Minimum required configuration:**
```env
# Database password (MUST change in production)
DB_PASSWORD=ATS_Secure_P@ssw0rd_2025!

# SendGrid (see section below for setup)
SENDGRID_API_KEY=your_actual_sendgrid_api_key_here
SENDGRID_FROM_EMAIL=your-verified-email@yourdomain.com

# Slack (see section below for setup)
SLACK_WEBHOOK_URL=https://hooks.slack.com/services/YOUR/ACTUAL/WEBHOOK/URL
```

### 3. Start All Services
```bash
# Start PostgreSQL, NocoDB, and Backend services
docker-compose up -d

# View logs to ensure everything started correctly
docker-compose logs -f
```

**Expected output:**
```
✓ PostgreSQL: Database started
✓ NocoDB: Service ready on http://localhost:8081
✓ Backend: Automation service ready on http://localhost:3001
```

### 4. Verify Services
Open in your browser:
- **NocoDB UI**: http://localhost:8081
- **Backend Health**: http://localhost:3001/health

---

## Configuration

### Environment Variables Explained

| Variable | Required | Description | Example |
|----------|----------|-------------|---------|
| `DB_PASSWORD` | ✅ Yes | PostgreSQL password | `SecurePassword123!` |
| `SENDGRID_API_KEY` | ✅ Yes | SendGrid API key for emails | `SG.xxxxxxxxxxxxx` |
| `SENDGRID_FROM_EMAIL` | ✅ Yes | Verified sender email | `noreply@company.com` |
| `SLACK_WEBHOOK_URL` | ✅ Yes | Slack incoming webhook URL | `https://hooks.slack.com/...` |
| `NODE_ENV` | ⚪ Optional | Environment mode | `development` or `production` |
| `BACKEND_PORT` | ⚪ Optional | Backend service port | `3001` (default) |

---

## NocoDB Setup

### 1. Initial Login
1. Open http://localhost:8081
2. **First time only**: Create admin account
   - Email: your-email@example.com
   - Password: Choose a secure password
   - This becomes your admin account

### 2. Connect to Database
The database is already connected via Docker Compose. You should see the `nocodb_ats_db` database with these tables:
- **Jobs** - Job postings
- **Candidates** - Applicant information
- **Applications** - Job applications
- **Interviews** - Interview schedules
- **Interview_Feedbacks** - Interview notes

### 3. Create Public Form for Candidates

**Step-by-step:**

1. **Open Candidates table**
   - Click on "Candidates" in the left sidebar

2. **Create Form View**
   - Click "+ Create View" button (top right)
   - Select "Form"
   - Name it: "Public Application Form"

3. **Configure Form Fields**
   - Show these fields (drag to reorder):
     - ✅ First Name (required)
     - ✅ Last Name (required)
     - ✅ Email (required)
     - ✅ Phone (optional)
     - ✅ LinkedIn URL (optional)
     - ✅ Resume URL (required)
     - ✅ Cover Letter (optional)
   - Hide internal fields:
     - ❌ ID
     - ❌ Created At
     - ❌ Updated At

4. **Customize Form Appearance**
   - Click "Theme" icon
   - Set banner image (optional)
   - Customize colors to match your brand
   - Add custom header text

5. **Enable File Upload**
   - Click on "Resume URL" field
   - Enable "File Upload"
   - Set max file size: 5MB
   - Allowed types: PDF, DOC, DOCX

6. **Get Public Form URL**
   - Click "Share" button
   - Copy the public form URL
   - Example: `https://localhost:8081/nc/form/xxxxx`
   - Share this URL with applicants!

### 4. Create Webhook for Automation

**Configure webhook to trigger backend automation:**

1. **Open Applications table**
   - Click on "Applications" in left sidebar

2. **Create Webhook**
   - Click on "..." menu (top right)
   - Select "Webhooks"
   - Click "+ New Webhook"

3. **Configure Webhook Settings**
   ```
   Title: Application Automation
   Event: After Insert, After Update
   Method: POST
   URL: http://backend:3001/api/webhooks/nocodb
   Headers: (leave empty)
   Body: {{ data }}
   ```

4. **Test Webhook**
   - Click "Test Webhook" button
   - Should see success message
   - Check backend logs: `docker-compose logs backend`

5. **Enable Webhook**
   - Toggle to "Active"
   - Click "Save"

**Repeat for Interviews table** if you want interview notifications:
```
Title: Interview Automation
Event: After Insert, After Update
Method: POST
URL: http://backend:3001/api/webhooks/nocodb
Body: {{ data }}
```

---

## SendGrid Configuration

SendGrid provides email delivery service. Free tier includes 100 emails/day.

### 1. Create SendGrid Account
1. Go to https://signup.sendgrid.com/
2. Sign up with your email
3. Verify your email address

### 2. Verify Sender Email
**Important:** SendGrid requires sender verification

1. Log in to SendGrid dashboard
2. Go to **Settings** → **Sender Authentication**
3. Choose **Single Sender Verification** (easier for testing)
4. Add your email address (e.g., `noreply@yourdomain.com`)
5. Check your email and verify

**For production:** Use Domain Authentication for better deliverability

### 3. Create API Key
1. Go to **Settings** → **API Keys**
2. Click **Create API Key**
3. Name: "ATS Automation"
4. Permissions: **Full Access** (or just "Mail Send")
5. Click **Create & View**
6. **⚠️ IMPORTANT:** Copy the API key NOW (shown only once)
   - Format: `SG.xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`

### 4. Update .env File
```env
SENDGRID_API_KEY=SG.your_actual_api_key_here
SENDGRID_FROM_EMAIL=noreply@yourdomain.com  # Must match verified email
```

### 5. Restart Backend Service
```bash
docker-compose restart backend
```

### 6. Test Email Configuration
```bash
# Send test email
curl -X POST http://localhost:3001/api/test/email \
  -H "Content-Type: application/json" \
  -d '{"email": "your-test-email@example.com"}'
```

Check your inbox for test email!

---

## Slack Configuration

Slack provides team notifications via webhooks (free).

### 1. Create Slack Workspace (if needed)
1. Go to https://slack.com/get-started
2. Click "Create a workspace"
3. Follow setup wizard

### 2. Create Channel
1. In Slack, click **+** next to "Channels"
2. Create channel: `#recruitment` (or your preferred name)
3. This channel will receive all ATS notifications

### 3. Add Incoming Webhooks App
1. Go to https://api.slack.com/apps
2. Click **Create New App**
3. Choose **From scratch**
4. App name: "ATS Automation"
5. Select your workspace
6. Click **Create App**

### 4. Enable Incoming Webhooks
1. In app settings, click **Incoming Webhooks**
2. Toggle **Activate Incoming Webhooks** to ON
3. Click **Add New Webhook to Workspace**
4. Select your `#recruitment` channel
5. Click **Allow**

### 5. Copy Webhook URL
You'll see a webhook URL like:
```
https://hooks.slack.com/services/T00000000/B00000000/XXXXXXXXXXXXXXXXXXXX
```

**⚠️ Keep this URL secret!**

### 6. Update .env File
```env
SLACK_WEBHOOK_URL=https://hooks.slack.com/services/YOUR/ACTUAL/WEBHOOK/URL
```

### 7. Restart Backend Service
```bash
docker-compose restart backend
```

### 8. Test Slack Integration
```bash
# Send test notification
curl -X POST http://localhost:3001/api/test/slack
```

Check your `#recruitment` channel for test message!

---

## Testing

### Full Flow Test

**Test the complete automation workflow:**

1. **Create a Test Job**
   - Open NocoDB at http://localhost:8081
   - Go to "Jobs" table
   - Click "+ Add Record"
   - Fill in:
     ```
     Title: Test Engineer
     Department: Engineering
     Status: Open
     Location: Remote
     Job Type: Full-time
     ```
   - Save

2. **Submit Test Application**
   - Open your public form URL (from NocoDB Form View)
   - Fill in candidate details:
     ```
     First Name: John
     Last Name: Doe
     Email: your-test-email@example.com
     Phone: +1234567890
     Resume: Upload a test PDF
     ```
   - Click Submit

3. **Verify Automation**

   **Check Email (candidate receives):**
   - ✅ Application confirmation email
   - Subject: "Application Received - Test Engineer"

   **Check Slack (#recruitment channel):**
   - ✅ New application notification
   - Shows candidate name, email, position

   **Check NocoDB:**
   - ✅ New record in "Candidates" table
   - ✅ New record in "Applications" table

4. **Test Status Update**
   - In NocoDB, open "Applications" table
   - Find your test application
   - Change status to "Interview Scheduled"
   - Add interview details:
     ```
     Interview Date: 2025-01-15
     Interview Time: 10:00 AM
     Interview Location: Video Call
     ```
   - Save

   **Verify:**
   - ✅ Email sent to candidate (Interview Scheduled)
   - ✅ Slack notification to team

5. **Test Offer Flow**
   - Change status to "Offer Extended"
   - Add offer details:
     ```
     Offered Salary: $100,000
     Start Date: 2025-02-01
     ```
   - Save

   **Verify:**
   - ✅ Offer email sent to candidate
   - ✅ Slack notification to team

### Monitoring Logs

**View real-time logs:**
```bash
# All services
docker-compose logs -f

# Backend only
docker-compose logs -f backend

# NocoDB only
docker-compose logs -f nocodb
```

**Check for errors:**
```bash
# Show last 100 lines with errors
docker-compose logs --tail=100 backend | grep -i error
```

---

## Troubleshooting

### Common Issues

#### 1. Backend Service Won't Start

**Symptoms:**
- Backend container exits immediately
- Error in logs: "Cannot find module"

**Solution:**
```bash
# Rebuild backend container
docker-compose down
docker-compose build backend --no-cache
docker-compose up -d
```

#### 2. Emails Not Sending

**Check 1: API Key Valid**
```bash
# Check backend logs for SendGrid errors
docker-compose logs backend | grep -i sendgrid
```

**Common errors:**
- `401 Unauthorized` → API key incorrect
- `403 Forbidden` → Email not verified
- `400 Bad Request` → Email format invalid

**Solution:**
1. Verify SENDGRID_API_KEY in .env
2. Verify sender email in SendGrid dashboard
3. Restart backend: `docker-compose restart backend`

**Check 2: Environment Variables**
```bash
# Verify backend has correct env vars
docker-compose exec backend env | grep SENDGRID
```

#### 3. Slack Notifications Not Working

**Symptoms:**
- No messages in Slack channel
- Backend logs show Slack errors

**Solution:**
1. Verify webhook URL in .env
2. Check webhook URL is active in Slack app settings
3. Test manually:
   ```bash
   curl -X POST "${SLACK_WEBHOOK_URL}" \
     -H "Content-Type: application/json" \
     -d '{"text": "Test message"}'
   ```

#### 4. Webhook Not Triggering

**Symptoms:**
- Applications created but no automation
- Backend logs don't show webhook received

**Check 1: Webhook URL Correct**
- In NocoDB webhook config, URL should be: `http://backend:3001/api/webhooks/nocodb`
- Use container name `backend`, NOT `localhost`

**Check 2: Webhook Active**
- In NocoDB, check webhook toggle is ON

**Check 3: Network Connectivity**
```bash
# Test from NocoDB container to backend
docker-compose exec nocodb curl http://backend:3001/health
```

#### 5. Port Already in Use

**Symptoms:**
- Error: "bind: address already in use"

**Solution:**
```bash
# Find process using port 3001
lsof -i :3001

# Kill process (replace PID)
kill -9 <PID>

# Or change port in docker-compose.yml
ports:
  - "3002:3001"  # Use 3002 instead
```

#### 6. Database Connection Errors

**Symptoms:**
- NocoDB shows "Database connection failed"
- Backend can't connect to PostgreSQL

**Solution:**
```bash
# Check PostgreSQL is running
docker-compose ps postgres

# Check database logs
docker-compose logs postgres

# Verify password in .env matches docker-compose.yml
```

### Debug Mode

Enable verbose logging:

```bash
# Edit .env
LOG_LEVEL=debug

# Restart services
docker-compose restart backend
```

### Reset Everything

If all else fails:

```bash
# Stop and remove all containers, volumes, networks
docker-compose down -v

# Remove all data
rm -rf postgres/data nocodb/data

# Start fresh
docker-compose up -d
```

**⚠️ Warning:** This deletes ALL data!

---

## Architecture Overview

```
┌─────────────────┐
│   Applicant     │
│   (Public)      │
└────────┬────────┘
         │
         │ Submits via
         │ Public Form
         ▼
┌─────────────────┐
│    NocoDB       │◄────── HR Team manages
│  (Port 8081)    │        applications
└────────┬────────┘
         │
         │ Webhook
         │ Trigger
         ▼
┌─────────────────┐
│  Backend API    │
│  (Port 3001)    │
└────┬───────┬────┘
     │       │
     │       │ Send notifications
     │       │
     ▼       ▼
┌─────────┐ ┌──────────┐
│SendGrid │ │  Slack   │
│ Email   │ │  Team    │
└─────────┘ └──────────┘
```

### Service Dependencies
1. **PostgreSQL** - Starts first (database)
2. **NocoDB** - Waits for PostgreSQL
3. **Backend** - Waits for NocoDB

### Data Flow
1. Applicant fills form → NocoDB stores data
2. NocoDB triggers webhook → Backend receives event
3. Backend processes event → Sends email (SendGrid)
4. Backend sends notification → Slack channel
5. HR team sees notification → Reviews in NocoDB

---

## Next Steps

### Level 2 Features Completed ✅
- ✅ Public application form
- ✅ Email automation (SendGrid)
- ✅ Slack notifications
- ✅ Docker-compose deployment
- ✅ Sample data included

### Recommended Enhancements
- 📊 **Analytics Dashboard** - Track recruitment metrics
- 🔒 **Authentication** - Add login for HR team
- 📱 **Mobile App** - Mobile interface for HR
- 🤖 **Level 3 - AI Features**:
  - Resume parsing (extract skills, experience)
  - Candidate matching (AI scoring)
  - Interview question suggestions

### Production Deployment
For production use, consider:
1. Use managed PostgreSQL (AWS RDS, Google Cloud SQL)
2. Use domain authentication for SendGrid
3. Set up SSL/TLS certificates
4. Use environment-specific .env files
5. Set up monitoring (Sentry, DataDog)
6. Configure backups for PostgreSQL
7. Use secrets management (AWS Secrets Manager, Vault)

---

## Support

### Documentation
- [Database Schema](DATABASE_SCHEMA.md)
- [Demo Script](DEMO_SCRIPT.md)
- [HR User Guide](HR_USER_GUIDE.md)

### Resources
- SendGrid Docs: https://docs.sendgrid.com/
- Slack API: https://api.slack.com/messaging/webhooks
- NocoDB Docs: https://docs.nocodb.com/
- Docker Docs: https://docs.docker.com/

### Getting Help
- Check logs: `docker-compose logs -f backend`
- Review this troubleshooting section
- Check GitHub Issues
- Join NocoDB Discord

---

**🎉 Congratulations!** You now have a fully functional ATS with automation!
