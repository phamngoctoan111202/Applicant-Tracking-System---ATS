# Detailed Setup Guide

This guide walks you through the complete setup process for the ATS project.

## Table of Contents
1. [Prerequisites](#prerequisites)
2. [Initial Setup](#initial-setup)
3. [Docker Configuration](#docker-configuration)
4. [Database Initialization](#database-initialization)
5. [NocoDB Setup](#nocodb-setup)
6. [Verification](#verification)
7. [Troubleshooting](#troubleshooting)

## Prerequisites

Ensure you have the following installed:

### Required
- **Docker** (v20.10 or higher)
  ```bash
  docker --version
  ```
- **Docker Compose** (v1.29 or higher)
  ```bash
  docker-compose --version
  ```

### Optional (for advanced operations)
- **PostgreSQL Client** (psql) - for direct database access
  ```bash
  # Ubuntu/Debian
  sudo apt-get install postgresql-client

  # macOS
  brew install postgresql

  # Windows
  # Download from https://www.postgresql.org/download/windows/
  ```
- **Git** - for version control

## Initial Setup

### 1. Create Environment File

```bash
cd /path/to/ApplicantTrackingSystem
cp .env.example .env
```

### 2. Configure Environment Variables

Edit `.env` and set a strong password:

```bash
# .env
DB_PASSWORD=YourStrongPassword123!@#$%
POSTGRES_USER=nocodb_user
POSTGRES_DB=nocodb_ats_db
BACKEND_PORT=3001
FRONTEND_PORT=3000
NODE_ENV=development
```

**Security Guidelines:**
- Use a password with at least 16 characters
- Include uppercase, lowercase, numbers, and special characters
- Never use default passwords in production
- Store the actual `.env` file securely (not in version control)

### 3. Create .gitignore

```bash
cat > .gitignore << 'EOF'
# Environment variables
.env
.env.local
.env.*.local

# Docker volumes
postgres/data/
nocodb/data/

# IDE
.vscode/
.idea/
*.swp
*.swo
*~

# Dependencies
node_modules/
package-lock.json
yarn.lock

# Build artifacts
dist/
build/
.next/

# Logs
logs/
*.log
npm-debug.log*

# OS
.DS_Store
Thumbs.db

# Testing
coverage/
.nyc_output/

# Temporary files
tmp/
temp/
*.tmp
EOF
```

## Docker Configuration

### 1. Understanding docker-compose.yml

The `docker-compose.yml` file defines three main components:

**PostgreSQL Service:**
- Image: postgres:14
- Port: 5432
- Volume: postgres/data (persistent storage)
- Health check: Ensures database is ready before NocoDB starts

**NocoDB Service:**
- Image: nocodb/nocodb:latest
- Port: 8080
- Depends on: PostgreSQL
- Configured with PostgreSQL connection details

**Network:**
- All services communicate through `ats-network` bridge network

### 2. Verify Docker Installation

```bash
# Test Docker
docker run --rm hello-world

# Test Docker Compose
docker-compose --version
```

### 3. Build and Start Services

```bash
# Navigate to project directory
cd /path/to/ApplicantTrackingSystem

# Pull latest images
docker-compose pull

# Start services in background
docker-compose up -d

# View logs
docker-compose logs -f

# Press Ctrl+C to exit logs
```

### 4. Verify Services Are Running

```bash
# List running containers
docker-compose ps

# Expected output:
# NAME                          COMMAND                  SERVICE     STATUS      PORTS
# nocodb-ats-postgres           postgres                 postgres    Up 2 mins   0.0.0.0:5432->5432/tcp
# nocodb-ats                    docker-entrypoint.sh     nocodb      Up 1 min    0.0.0.0:8080->8080/tcp
```

## Database Initialization

### 1. Wait for Database Readiness

The docker-compose setup includes health checks. PostgreSQL should be ready within 30 seconds:

```bash
# Check PostgreSQL health
docker-compose ps

# Status should show "healthy" for postgres service
```

### 2. Connect to Database (Optional)

If you have PostgreSQL client installed:

```bash
# Connect to database
psql -h localhost -U nocodb_user -d nocodb_ats_db

# You'll be prompted for password (from .env)
# Once connected, view tables:
\dt

# Exit
\q
```

### 3. Initial Schema

The database is initialized as empty. You'll create tables through the NocoDB interface in the next section.

## NocoDB Setup

### 1. Access NocoDB

Open your browser and navigate to:
```
http://localhost:8080
```

You should see the NocoDB login screen.

### 2. Create Admin Account

1. Click **"Sign Up"** on the login page
2. Enter your email and password
3. Click **"Sign Up"**

The admin account will be created and you'll be logged in.

### 3. Create Base

1. Click **"New Base"** or **"+"**
2. Name it: `ATS` or `Applicant Tracking System`
3. Select connection: Choose the PostgreSQL connection (already configured)
4. Click **"Create"**

### 4. Create Tables

You'll manually create 4 core tables. For detailed table structures, see [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md).

**Quick Table Creation:**
1. In your base, click **"New Table"** or **"+"**
2. Name the table (e.g., "Jobs")
3. Add fields as specified in [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md)
4. Repeat for: Candidates, Applications, Interview_Feedback

### 5. Create Views

For each table, create multiple views for different use cases:
- **Grid View** - Default table view
- **Kanban View** - For workflow visualization
- **Form View** - For data entry
- **Gallery View** - For candidate browsing

See [VIEWS_GUIDE.md](VIEWS_GUIDE.md) for detailed instructions.

## Verification

### 1. Services Running

```bash
docker-compose ps
```

Both PostgreSQL and NocoDB should show status "Up".

### 2. NocoDB Accessible

```bash
curl http://localhost:8080/api/v1/health

# Should return: {"message":"OK"}
```

### 3. PostgreSQL Accessible

```bash
# From host machine (requires psql client)
psql -h localhost -U nocodb_user -d nocodb_ats_db -c "SELECT version();"

# Or from container
docker-compose exec postgres psql -U nocodb_user -d nocodb_ats_db -c "SELECT version();"
```

### 4. Data Persists

After restarting services, your data should remain:

```bash
# Stop services (but keep volumes)
docker-compose down

# Start again
docker-compose up -d

# Check data is still there in NocoDB
```

## Troubleshooting

### NocoDB Won't Start

**Symptom:** `nocodb-ats` container exits immediately

**Solution:**
```bash
# Check logs
docker-compose logs nocodb-ats

# Common causes:
# 1. PostgreSQL not ready - wait 30 seconds and restart
docker-compose restart nocodb

# 2. Port 8080 already in use - change port in docker-compose.yml
# 3. Permission issues - check docker permissions
sudo usermod -aG docker $USER
```

### PostgreSQL Connection Error

**Symptom:** NocoDB shows "Cannot connect to database"

**Solution:**
```bash
# Verify PostgreSQL is running
docker-compose logs postgres

# Check credentials in .env match docker-compose.yml
grep "POSTGRES_" .env
grep "NC_DB_" docker-compose.yml

# Restart PostgreSQL
docker-compose restart postgres
```

### Port Already in Use

**Symptom:** Error like "Bind for 0.0.0.0:5432 failed: port is already allocated"

**Solution:**
```bash
# Find what's using the port (macOS/Linux)
lsof -i :5432
lsof -i :8080

# Option 1: Change port in docker-compose.yml
# Option 2: Kill the process using the port
kill -9 <PID>

# Option 3: Use different port
# Edit docker-compose.yml and change:
# ports:
#   - "5433:5432"  # Changed from 5432
```

### Volumes Not Persisting

**Symptom:** Data disappears after restarting containers

**Solution:**
```bash
# Check volume status
docker volume ls | grep ats

# Verify volume mount in docker-compose.yml
grep -A 2 "volumes:" docker-compose.yml

# Check disk space
df -h

# If volumes corrupted, reset (⚠️ will delete data):
docker-compose down -v
docker-compose up -d
```

### Memory Issues

**Symptom:** Container killed, "Out of memory" errors

**Solution:**
Add memory limits to docker-compose.yml:
```yaml
services:
  postgres:
    deploy:
      resources:
        limits:
          memory: 1G
  nocodb:
    deploy:
      resources:
        limits:
          memory: 512M
```

### Connection Timeout from Host

**Symptom:** Cannot connect to PostgreSQL from host machine

**Solution:**
```bash
# 1. Verify port mapping
docker-compose ps

# 2. Test connection
docker run --rm --network ats-network postgres:14 \
  psql -h postgres -U nocodb_user -d nocodb_ats_db -c "SELECT 1"

# 3. From host, explicitly test
curl -v telnet://localhost:5432

# 4. If still failing, check docker network
docker network inspect ats-network
```

## Next Steps

1. **Create Database Tables** - Follow [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md)
2. **Setup Views** - See [VIEWS_GUIDE.md](VIEWS_GUIDE.md)
3. **Configure Automation** - Read [AUTOMATION_GUIDE.md](AUTOMATION_GUIDE.md)
4. **Plan Upgrades** - Review [UPGRADE-GUIDE.md](UPGRADE-GUIDE.md)

## Support

For issues not listed above:

1. Check Docker logs:
   ```bash
   docker-compose logs
   ```

2. Check NocoDB documentation: https://docs.nocodb.com/

3. Check PostgreSQL documentation: https://www.postgresql.org/docs/

4. Review the plan file: See `/home/noatnoat/.claude/plans/humming-crunching-pony.md`
