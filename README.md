# Applicant Tracking System (ATS) - Level 2 with Automation ✨

🚀 **Scalable, Automated Recruitment Platform**

Enterprise-grade ATS with full automation capabilities. Level 2 includes public application forms, automated email notifications, Slack integrations, and complete Docker deployment.

## Quick Start (5 minutes)

### 1. Configure Environment
```bash
cd Applicant-Tracking-System---ATS

# Edit .env with your credentials
nano .env

# Required configuration:
# - DB_PASSWORD (database password)
# - SENDGRID_API_KEY (get from sendgrid.com)
# - SENDGRID_FROM_EMAIL (verified sender email)
# - SLACK_WEBHOOK_URL (get from slack.com/apps)
```

### 2. Start All Services
```bash
# Start PostgreSQL, NocoDB, and Backend automation service
docker-compose up -d

# View logs
docker-compose logs -f
```

### 3. Access NocoDB
Open your browser: **http://localhost:8081**

Create your admin account on first login.

### 4. Verify Services
- **NocoDB UI**: http://localhost:8081
- **Backend Health**: http://localhost:3001/health
- **Sample data**: Automatically loaded!

### 5. Configure NocoDB (One-time Setup)
1. Create public form for applicants (see [docs/LEVEL2_SETUP.md](docs/LEVEL2_SETUP.md))
2. Configure webhooks for automation
3. Share public form URL with applicants

**📚 Full setup guide:** [docs/LEVEL2_SETUP.md](docs/LEVEL2_SETUP.md)

## 📋 Documentation Map

| Document | Purpose |
|----------|---------|
| **[docs/README.md](docs/README.md)** | Full project overview & features |
| **[docs/LEVEL2_SETUP.md](docs/LEVEL2_SETUP.md)** | ⭐ Complete Level 2 setup guide (START HERE) |
| **[docs/DATABASE_SCHEMA.md](docs/DATABASE_SCHEMA.md)** | Table structures & field specifications |
| **[docs/DEMO_SCRIPT.md](docs/DEMO_SCRIPT.md)** | Presentation script for demos |
| **[docs/HR_USER_GUIDE.md](docs/HR_USER_GUIDE.md)** | User guide for HR staff |
| **[docs/AUTOMATION_GUIDE.md](docs/AUTOMATION_GUIDE.md)** | Email & Slack automation reference |
| **[docs/VIEWS_GUIDE.md](docs/VIEWS_GUIDE.md)** | Creating views in NocoDB |

## 🏗️ Project Structure

```
Applicant-Tracking-System---ATS/
├── docker-compose.yml          # PostgreSQL + NocoDB + Backend services
├── .env                        # Environment variables (configured)
├── README.md                   # This file
│
├── docs/                       # 📚 Comprehensive Documentation
│   ├── README.md              # Full project overview
│   ├── LEVEL2_SETUP.md        # ⭐ Complete Level 2 setup guide
│   ├── DATABASE_SCHEMA.md     # Table designs & relationships
│   ├── DEMO_SCRIPT.md         # Presentation & demo guide
│   ├── HR_USER_GUIDE.md       # User guide for HR teams
│   ├── AUTOMATION_GUIDE.md    # Email/Slack automation reference
│   └── VIEWS_GUIDE.md         # NocoDB views setup
│
├── postgres/                   # PostgreSQL database
│   ├── data/                  # Database files (auto-created)
│   └── init-scripts/          # Initialization & sample data
│       ├── 01-init.sql        # Database schema
│       └── 02-sample-data.sql # Sample data (25 candidates, 40 applications)
│
├── nocodb/                     # NocoDB data
│   └── data/                  # NocoDB configuration (auto-created)
│
└── backend/                    # Node.js Automation Service ✅
    ├── Dockerfile             # Backend container definition
    ├── package.json           # Node.js dependencies
    └── src/
        ├── index.js           # Express server entry point
        ├── controllers/
        │   └── webhooks.js    # Webhook processing logic
        ├── routes/
        │   └── webhooks.js    # API routes
        └── services/
            ├── email.js       # SendGrid email service
            └── slack.js       # Slack notifications
```

## 🎯 Level 2 Features (Implemented ✅)

### Core Features
✅ **Public Application Form**
- NocoDB built-in form builder (no custom frontend needed)
- File upload for resumes
- Mobile-responsive design
- Customizable branding

✅ **Automated Email Notifications (SendGrid)**
- Application confirmation emails
- Interview scheduling emails
- Offer letter emails
- Status update notifications
- Professional HTML templates

✅ **Slack Team Notifications**
- New application alerts
- Status change updates
- Interview scheduled notifications
- Offer extended celebrations
- Hiring announcements

✅ **Backend Automation Service**
- Node.js + Express API
- Webhook processing from NocoDB
- SendGrid integration
- Slack webhook integration
- Health check endpoints
- Docker containerized

✅ **Complete Docker Setup**
- PostgreSQL database
- NocoDB interface
- Backend automation service
- Network-isolated containers
- Health checks for all services

✅ **Sample Data Included**
- 8 job postings across departments
- 25 diverse candidate profiles
- 40 applications at various stages
- 20 interview feedback records

### What's NOT Included (Optional Level 3)
🔜 **AI Features** (not required for most use cases):
- Resume parsing with AI
- Candidate skill matching
- Automated screening

🔜 **Custom Frontend** (NocoDB provides UI):
- React dashboard
- Custom visualizations

**Note:** Level 2 provides full functionality for most recruitment needs!

## 🚀 Getting Started

### Prerequisites
- **Docker Desktop** (v20.10+)
- **Docker Compose** (v2.0+)
- **Web browser** (Chrome, Firefox, Safari)
- **Email** for SendGrid account (free tier: 100 emails/day)
- **Slack workspace** (free tier available)

### Step-by-Step Setup

**⏱️ Total time: 15-20 minutes**

1. **Get API Keys** (can do in parallel):
   - **SendGrid**: Sign up at [sendgrid.com](https://sendgrid.com) → Create API key
   - **Slack**: Go to [api.slack.com/apps](https://api.slack.com/apps) → Create app → Add webhook

2. **Configure environment**
   ```bash
   cd Applicant-Tracking-System---ATS
   nano .env
   ```

   Update these values:
   ```env
   DB_PASSWORD=your_secure_password_here
   SENDGRID_API_KEY=SG.your_actual_api_key_here
   SENDGRID_FROM_EMAIL=verified-email@yourdomain.com
   SLACK_WEBHOOK_URL=https://hooks.slack.com/services/YOUR/ACTUAL/URL
   ```

3. **Start all services**
   ```bash
   docker-compose up -d

   # Wait for services to start (30-60 seconds)
   docker-compose logs -f backend
   ```

4. **Access NocoDB**
   - Open http://localhost:8081
   - Create admin account (first login)
   - Database already connected with sample data!

5. **Configure NocoDB** (one-time setup):
   - Create public application form
   - Set up webhooks for automation

   **📖 Follow:** [docs/LEVEL2_SETUP.md](docs/LEVEL2_SETUP.md) for detailed steps

6. **Test the system**
   - Submit test application via public form
   - Check email inbox for confirmation
   - Check Slack channel for notification

   **📖 See:** [docs/DEMO_SCRIPT.md](docs/DEMO_SCRIPT.md) for full test flow

**🎉 Done!** Your ATS is ready for production use.

## 🔐 Security

⚠️ **Important:**
- Change `.env` database password before production
- Never commit `.env` file to Git
- Use strong passwords (16+ characters, mixed case, numbers, symbols)
- Rotate credentials every 90 days
- Use `.env.example` as template for version control

## 🛠️ Common Commands

### View logs
```bash
# All services
docker-compose logs -f

# Backend only
docker-compose logs -f backend

# Last 100 lines
docker-compose logs --tail=100 backend
```

### Restart services
```bash
# Restart all
docker-compose restart

# Restart backend only (after env changes)
docker-compose restart backend
```

### Stop services
```bash
docker-compose down
```

### Health checks
```bash
# Backend health
curl http://localhost:3001/health

# NocoDB health
curl http://localhost:8081/health
```

### Access PostgreSQL
```bash
docker-compose exec postgres psql -U nocodb_user -d nocodb_ats_db
```

### Backup database
```bash
docker-compose exec postgres pg_dump -U nocodb_user -d nocodb_ats_db > backup_$(date +%Y%m%d).sql
```

### Restore database
```bash
cat backup_20251215.sql | docker-compose exec -T postgres psql -U nocodb_user -d nocodb_ats_db
```

### Reset database (⚠️ loses all data)
```bash
docker-compose down -v
rm -rf postgres/data nocodb/data
docker-compose up -d
```

### Test integrations
```bash
# Test email
curl -X POST http://localhost:3001/api/test/email \
  -H "Content-Type: application/json" \
  -d '{"email": "your-email@example.com"}'

# Test Slack
curl -X POST http://localhost:3001/api/test/slack
```

## 📖 Learn More

- **NocoDB Docs:** https://docs.nocodb.com/
- **PostgreSQL Docs:** https://www.postgresql.org/docs/
- **Docker Docs:** https://docs.docker.com/

## 🎓 Next Steps

### For First-Time Users
1. **📖 Read [docs/LEVEL2_SETUP.md](docs/LEVEL2_SETUP.md)** - Complete setup guide
2. **🎬 Follow [docs/DEMO_SCRIPT.md](docs/DEMO_SCRIPT.md)** - Test full workflow
3. **👥 Read [docs/HR_USER_GUIDE.md](docs/HR_USER_GUIDE.md)** - HR team training

### For Developers
1. **📋 Review [docs/DATABASE_SCHEMA.md](docs/DATABASE_SCHEMA.md)** - Database structure
2. **⚙️ Check [backend/src/](backend/src/)** - Backend code
3. **🔗 See [docs/AUTOMATION_GUIDE.md](docs/AUTOMATION_GUIDE.md)** - Integration details

### For Presentations
1. **🎯 Use [docs/DEMO_SCRIPT.md](docs/DEMO_SCRIPT.md)** - 15-minute demo
2. **📊 Show sample data** - Pre-loaded in database
3. **💼 Share [docs/HR_USER_GUIDE.md](docs/HR_USER_GUIDE.md)** - User documentation

## 🐛 Troubleshooting

### Emails not sending
**Check 1:** Verify SendGrid API key
```bash
docker-compose logs backend | grep -i sendgrid
```

**Check 2:** Verify sender email is verified in SendGrid dashboard

**Check 3:** Restart backend after .env changes
```bash
docker-compose restart backend
```

### Slack notifications not working
**Check:** Webhook URL in .env is correct
```bash
# Test manually
curl -X POST "${SLACK_WEBHOOK_URL}" \
  -H "Content-Type: application/json" \
  -d '{"text": "Test from ATS"}'
```

### Webhook not triggering
**Check 1:** Webhook URL in NocoDB uses `http://backend:3001` (not localhost)

**Check 2:** Webhook is toggled to "Active" in NocoDB

**Check 3:** Backend service is running
```bash
docker-compose ps backend
```

### "Connection to a private network IP is blocked"
**Issue:** NocoDB blocks webhook calls to private IPs by default

**Solution:** Add this to docker-compose.yml under `nocodb` service:
```yaml
environment:
  NC_ALLOW_LOCAL_HOOKS: "true"
```

Then restart:
```bash
docker-compose restart nocodb
```

### "Missing candidate email or name"
**Issue:** Backend cannot parse webhook data from NocoDB

**Check logs:**
```bash
docker-compose logs backend --tail=50
```

**If you see:** `⚠️ Missing candidate email or name, skipping notifications`

**Solution:** Update [backend/src/controllers/webhooks.js:75-76](backend/src/controllers/webhooks.js#L75-L76):
```javascript
// OLD (incorrect):
const records = Array.isArray(data) ? data : [data];

// NEW (correct):
const records = data.rows || (Array.isArray(data) ? data : [data]);
```

Then restart backend:
```bash
docker-compose restart backend
```

**📚 Full troubleshooting guide:** [docs/MY_SETUP_VALUES.md](docs/MY_SETUP_VALUES.md#troubleshooting)
curl http://localhost:3001/health
```

### Port already in use
**Note:** NocoDB uses port 8081 (not 8080) to avoid conflicts.

If still conflicts:
```bash
# Check what's using the port
lsof -i :8081

# Edit docker-compose.yml to use different port
```

### Complete troubleshooting guide
See **[docs/LEVEL2_SETUP.md](docs/LEVEL2_SETUP.md) → Troubleshooting section** for detailed solutions

## 📄 License

[Add your license here]

## 🤝 Contributing

[Add contribution guidelines here]

## 📞 Support

For detailed guides on specific topics, refer to the documentation in the `docs/` directory.

---

## 💰 Cost Breakdown (Free Tier)

| Service | Free Tier | Cost After Free Tier |
|---------|-----------|---------------------|
| **SendGrid** | 100 emails/day | $19.95/mo for 50k emails |
| **Slack** | Unlimited messages | Free forever |
| **NocoDB** | Open source | Free forever |
| **PostgreSQL** | Open source | Free forever |
| **Hosting** | Local development | $5-20/mo for VPS |

**Total monthly cost:** $0 (free tier) to $20/mo (with hosting)

---

## 🏆 Why This ATS?

### vs. Lever / Greenhouse ($$$)
- ✅ **Cost**: Free vs $6,000+/year
- ✅ **Customization**: Full control vs vendor lock-in
- ✅ **Data ownership**: Your database vs their servers

### vs. Excel Spreadsheets
- ✅ **Automation**: Emails sent automatically vs manual copy-paste
- ✅ **Collaboration**: Real-time updates vs version conflicts
- ✅ **Scalability**: Handles 1000s of applications vs slow performance

### vs. Airtable
- ✅ **Cost**: Free vs $20/user/month
- ✅ **Privacy**: Self-hosted vs cloud-only
- ✅ **Features**: Equivalent functionality

---

**Current Version:** Level 2 - Automated Recruitment Platform
**Last Updated:** 2025-12-15
**Status:** Production-ready ✅

Built with modern tools: NocoDB • PostgreSQL • Node.js • SendGrid • Slack • Docker
