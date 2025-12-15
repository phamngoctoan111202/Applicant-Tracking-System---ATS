# Applicant Tracking System (ATS) - Level 1 MVP

🚀 **Scalable, No-Code/Low-Code Recruitment Platform**

Build an enterprise-grade ATS that grows with your organization. Start with Level 1 MVP, upgrade seamlessly to Level 2 (intermediate) and Level 3 (advanced) without major refactoring.

## Quick Start (2 minutes)

### 1. Start Docker Services
```bash
cd /home/noatnoat/ApplicantTrackingSystem
cp .env.example .env
# Edit .env and change DB_PASSWORD to something strong
docker-compose up -d
```

### 2. Access NocoDB
Open your browser: **http://localhost:8080**

Create your admin account on first login.

### 3. Create Database Tables
Follow [docs/DATABASE_SCHEMA.md](docs/DATABASE_SCHEMA.md) to create:
- Jobs
- Candidates
- Applications
- Interview_Feedback

### 4. Create Views
Use [docs/VIEWS_GUIDE.md](docs/VIEWS_GUIDE.md) to add:
- Grid View (browse all records)
- Kanban View (workflow visualization)
- Form View (data entry)
- Gallery View (visual browsing)

## 📋 Documentation Map

| Document | Purpose |
|----------|---------|
| **[docs/README.md](docs/README.md)** | Full project overview & features |
| **[docs/SETUP.md](docs/SETUP.md)** | Detailed installation guide |
| **[docs/DATABASE_SCHEMA.md](docs/DATABASE_SCHEMA.md)** | Table structures & field specifications |
| **[docs/VIEWS_GUIDE.md](docs/VIEWS_GUIDE.md)** | Creating views in NocoDB |
| **[docs/AUTOMATION_GUIDE.md](docs/AUTOMATION_GUIDE.md)** | Email & Slack automation (Level 2+) |
| **[UPGRADE-GUIDE.md](docs/UPGRADE-GUIDE.md)** | Level 1 → 2 → 3 upgrade path *(coming soon)* |
| **[DATABASE-MIGRATION-GUIDE.md](docs/DATABASE-MIGRATION-GUIDE.md)** | Schema evolution & migrations *(coming soon)* |
| **[API-EXPANSION-GUIDE.md](docs/API-EXPANSION-GUIDE.md)** | Building REST API (Level 2+) *(coming soon)* |
| **[SCALABILITY-CHECKLIST.md](docs/SCALABILITY-CHECKLIST.md)** | Performance optimization *(coming soon)* |

## 🏗️ Project Structure

```
ApplicantTrackingSystem/
├── docker-compose.yml          # PostgreSQL + NocoDB configuration
├── .env                        # Environment variables (SECRET - don't commit)
├── .env.example                # Environment template (for Git)
├── .gitignore                  # Git ignore rules
├── README.md                   # This file
│
├── docs/                       # 📚 Documentation (10+ guides)
│   ├── README.md              # Full project overview
│   ├── SETUP.md               # Installation & configuration
│   ├── DATABASE_SCHEMA.md     # Table designs & relationships
│   ├── VIEWS_GUIDE.md         # NocoDB views setup
│   ├── AUTOMATION_GUIDE.md    # Email/Slack automation
│   ├── UPGRADE-GUIDE.md       # Level 1→2→3 path (TODO)
│   ├── DATABASE-MIGRATION-GUIDE.md
│   ├── API-EXPANSION-GUIDE.md
│   └── SCALABILITY-CHECKLIST.md
│
├── config/                     # Configuration files
│   ├── nginx.conf             # Reverse proxy (Level 2+)
│   └── backup.sh              # Database backup script
│
├── postgres/                   # PostgreSQL data
│   ├── data/                  # Database files (auto-created)
│   └── init-scripts/          # Initialization SQL
│
├── nocodb/                     # NocoDB configuration
│   └── data/                  # NocoDB data (auto-created)
│
├── backend/                    # Node.js API (Level 2+)
│   ├── src/                   # Source code (TODO)
│   ├── package.json           # Dependencies (TODO)
│   └── .env.example
│
└── frontend/                   # React UI (Level 2+)
    ├── src/                   # Source code (TODO)
    ├── package.json           # Dependencies (TODO)
    └── .env.example
```

## 🎯 Feature Levels

### Level 1: MVP (Current)
✅ **Done:**
- NocoDB interface for data management
- PostgreSQL database setup
- 4 core tables (Jobs, Candidates, Applications, Interview_Feedback)
- Multiple views (Grid, Kanban, Form, Gallery)
- Role-based field permissions

📚 **Documentation:**
- Comprehensive setup guides
- Database schema documentation
- Views configuration guide
- Automation setup for Level 2+

### Level 2: Intermediate (Ready for Implementation)
📅 **Backend:**
- REST API (Node.js + Express)
- Authentication (JWT)
- Role-based access control (RBAC)
- Email notifications (SendGrid)
- Slack integrations

📅 **Frontend:**
- React dashboard
- Advanced filtering & search
- Application pipeline visualization
- Candidate management interface

### Level 3: Advanced (Ready for Planning)
🔜 **AI & Automation:**
- Resume parsing & skill extraction
- AI-powered candidate matching
- Automated workflow orchestration
- Video interview integration

🔜 **Scale & Performance:**
- S3 document storage
- Full-text search
- Advanced analytics & reporting
- Audit logging & compliance

## 🚀 Getting Started

### Prerequisites
- Docker & Docker Compose
- Web browser
- 1GB available disk space

### Step-by-Step

1. **Clone or download** this project
   ```bash
   cd /path/to/ApplicantTrackingSystem
   ```

2. **Setup environment**
   ```bash
   cp .env.example .env
   # Edit .env - change DB_PASSWORD to strong password
   nano .env  # or use your editor
   ```

3. **Start services**
   ```bash
   docker-compose up -d
   ```

4. **Wait for services** (30 seconds)
   ```bash
   docker-compose ps
   # Both postgres and nocodb should show "Up" status
   ```

5. **Access NocoDB**
   ```
   http://localhost:8080
   ```

6. **Create admin account** on first login

7. **Follow DATABASE_SCHEMA.md** to create tables

8. **Follow VIEWS_GUIDE.md** to create views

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
docker-compose logs -f
```

### Stop services
```bash
docker-compose down
```

### Access PostgreSQL
```bash
docker-compose exec postgres psql -U nocodb_user -d nocodb_ats_db
```

### Reset database (⚠️ loses all data)
```bash
docker-compose down -v
docker-compose up -d
```

### Backup database
```bash
docker-compose exec postgres pg_dump -U nocodb_user -d nocodb_ats_db > backup.sql
```

## 📖 Learn More

- **NocoDB Docs:** https://docs.nocodb.com/
- **PostgreSQL Docs:** https://www.postgresql.org/docs/
- **Docker Docs:** https://docs.docker.com/

## 🎓 Next Steps

1. **Read [docs/SETUP.md](docs/SETUP.md)** - Detailed installation
2. **Read [docs/DATABASE_SCHEMA.md](docs/DATABASE_SCHEMA.md)** - Database design
3. **Follow [docs/VIEWS_GUIDE.md](docs/VIEWS_GUIDE.md)** - Create views
4. **Check [docs/AUTOMATION_GUIDE.md](docs/AUTOMATION_GUIDE.md)** - For Level 2+ planning
5. **Review implementation plan** in `/home/noatnoat/.claude/plans/humming-crunching-pony.md`

## 🐛 Troubleshooting

### NocoDB won't start
```bash
# Check logs
docker-compose logs nocodb

# Wait a bit longer and restart
docker-compose restart nocodb
```

### Port already in use
Edit `docker-compose.yml` and change port numbers:
```yaml
postgres:
  ports:
    - "5433:5432"  # Changed from 5432

nocodb:
  ports:
    - "8081:8080"  # Changed from 8080
```

For more help, see **[docs/SETUP.md](docs/SETUP.md) → Troubleshooting section**

## 📄 License

[Add your license here]

## 🤝 Contributing

[Add contribution guidelines here]

## 📞 Support

For detailed guides on specific topics, refer to the documentation in the `docs/` directory.

---

**Current Version:** Level 1 MVP
**Last Updated:** 2025-12-01
**Status:** Ready for Level 1 implementation

Made with ❤️ by the ATS Team
