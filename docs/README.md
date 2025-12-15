# Applicant Tracking System (ATS) - Level 1 MVP

A scalable, no-code/low-code Applicant Tracking System built with NocoDB and PostgreSQL. Designed to evolve seamlessly from Level 1 (MVP) → Level 2 (Intermediate) → Level 3 (Advanced) without major refactoring.

## Quick Start

### Prerequisites
- Docker & Docker Compose
- Git (optional, for cloning)

### 1. Setup Environment

```bash
cd /path/to/ApplicantTrackingSystem
cp .env.example .env
```

Edit `.env` and change the `DB_PASSWORD` to a strong password:

```bash
# .env
DB_PASSWORD=your_strong_password_here
```

### 2. Start Services

```bash
docker-compose up -d
```

This will start:
- **PostgreSQL 14** on `localhost:5432`
- **NocoDB** on `http://localhost:8080`

### 3. Access NocoDB

Open your browser and navigate to:
```
http://localhost:8080
```

Create your admin account on first login.

## Project Structure

```
ApplicantTrackingSystem/
├── docker-compose.yml          # Docker services configuration
├── .env                        # Environment variables (DO NOT COMMIT)
├── .env.example                # Environment template (safe to commit)
├── .gitignore                  # Git ignore rules
│
├── docs/                       # Documentation
│   ├── README.md              # This file
│   ├── SETUP.md               # Detailed setup guide
│   ├── DATABASE_SCHEMA.md     # Database design documentation
│   ├── VIEWS_GUIDE.md         # NocoDB views setup guide
│   ├── AUTOMATION_GUIDE.md    # Email & Slack automation
│   ├── UPGRADE-GUIDE.md       # Level 1→2→3 upgrade path
│   ├── DATABASE-MIGRATION-GUIDE.md
│   ├── API-EXPANSION-GUIDE.md
│   └── SCALABILITY-CHECKLIST.md
│
├── config/                     # Configuration files
│   ├── nginx.conf             # Reverse proxy config (Level 2+)
│   └── backup.sh              # Database backup script
│
├── postgres/                   # PostgreSQL data
│   ├── data/                  # Volume mount for database files
│   └── init-scripts/          # Initialization scripts
│
├── nocodb/                     # NocoDB configuration
│   └── data/                  # NocoDB data directory
│
├── backend/                    # Node.js Express API (Level 1+)
│   ├── src/
│   ├── package.json
│   └── .env.example
│
└── frontend/                   # React frontend (Level 2+)
    ├── src/
    ├── package.json
    └── .env.example
```

## Feature Levels

### Level 1 (MVP) - Current
- ✅ NocoDB interface for data management
- ✅ 4 core tables: Jobs, Candidates, Applications, Interview_Feedback
- ✅ Role-based views (HR, Recruiter, Hiring Manager, Interviewer)
- ✅ Kanban view for application workflow
- ✅ Form view for data entry
- ✅ Grid & Gallery views for browsing
- ✅ PostgreSQL database

### Level 2 (Intermediate) - Ready for Implementation
- 📅 REST API (Node.js + Express)
- 📅 React Frontend Dashboard
- 📅 Email notifications (SendGrid)
- 📅 Slack integrations
- 📅 Role-based access control (RBAC)
- 📅 Authentication (JWT)
- 📅 Advanced filtering & search

### Level 3 (Advanced) - Ready for Implementation
- 🔜 AI-powered candidate matching
- 🔜 Document parsing (resume/CV)
- 🔜 Video interview integration
- 🔜 Advanced analytics & reporting
- 🔜 Workflow automation (multi-step)
- 🔜 S3 file storage
- 🔜 Audit logging & compliance

## Database Schema

The database is designed to support all three levels from the start. Level 1 uses core tables:

- **Jobs** - Job positions (18 fields)
- **Candidates** - Applicant information (20 fields)
- **Applications** - Job applications (20 fields)
- **Interview_Feedback** - Interview notes (19 fields)

See [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md) for complete field specifications.

## User Roles & Permissions

- **Admin** - Full system access
- **HR Manager** - Recruitment management
- **Recruiter** - Candidate screening
- **Hiring Manager** - Applicant review
- **Interviewer** - Interview feedback
- **Viewer** - Read-only access

## Common Tasks

### Access Database Directly

```bash
# Connect to PostgreSQL
docker exec -it nocodb-ats-postgres psql -U nocodb_user -d nocodb_ats_db

# View tables
\dt

# Exit
\q
```

### View PostgreSQL Logs

```bash
docker logs nocodb-ats-postgres
```

### View NocoDB Logs

```bash
docker logs nocodb-ats
```

### Stop Services

```bash
docker-compose down
```

### Reset Database (⚠️ Deletes all data)

```bash
docker-compose down -v
docker-compose up -d
```

## Documentation

- [SETUP.md](SETUP.md) - Detailed installation and configuration
- [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md) - Complete schema documentation
- [VIEWS_GUIDE.md](VIEWS_GUIDE.md) - Creating and configuring views
- [AUTOMATION_GUIDE.md](AUTOMATION_GUIDE.md) - Email & Slack automation setup
- [UPGRADE-GUIDE.md](UPGRADE-GUIDE.md) - Upgrading from Level 1 to Level 2/3
- [DATABASE-MIGRATION-GUIDE.md](DATABASE-MIGRATION-GUIDE.md) - Schema evolution
- [API-EXPANSION-GUIDE.md](API-EXPANSION-GUIDE.md) - Building REST APIs
- [SCALABILITY-CHECKLIST.md](SCALABILITY-CHECKLIST.md) - Performance optimization

## Troubleshooting

### NocoDB not starting
```bash
# Check logs
docker logs nocodb-ats

# Restart services
docker-compose restart
```

### PostgreSQL connection error
```bash
# Verify PostgreSQL is running
docker ps | grep postgres

# Check PostgreSQL logs
docker logs nocodb-ats-postgres
```

### Port already in use
Change ports in `docker-compose.yml`:
```yaml
services:
  postgres:
    ports:
      - "5433:5432"  # Change 5432 to 5433
  nocodb:
    ports:
      - "8081:8080"  # Change 8080 to 8081
```

## Next Steps

1. **Review [SETUP.md](SETUP.md)** for detailed configuration
2. **Read [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md)** to understand the database design
3. **Follow [VIEWS_GUIDE.md](VIEWS_GUIDE.md)** to create views in NocoDB
4. **Check [UPGRADE-GUIDE.md](UPGRADE-GUIDE.md)** for future Level 2+ implementation
5. **Use [AUTOMATION_GUIDE.md](AUTOMATION_GUIDE.md)** to setup email/Slack notifications

## Security Notes

⚠️ **Important Security Reminders:**

1. **Change default passwords** in `.env` before deploying to production
2. **Do NOT commit `.env`** - it contains sensitive information
3. **Use strong DB_PASSWORD** (minimum 16 characters with mixed case, numbers, symbols)
4. **Update JWT_SECRET** for any authentication (Level 2+)
5. **Enable SSL/TLS** in production (configure in nginx.conf)
6. **Regular backups** - use `config/backup.sh` script
7. **Keep Docker images updated** - run `docker-compose pull` regularly

## Support & Documentation

For detailed guides on each feature, see the `docs/` directory. For upgrade paths and best practices, refer to [UPGRADE-GUIDE.md](UPGRADE-GUIDE.md).

## License

[Add your license here]

## Version

- **Current**: Level 1 MVP
- **Last Updated**: 2025-12-01
