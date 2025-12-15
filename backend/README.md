# ATS Backend API (Level 2+)

Node.js + Express REST API for the Applicant Tracking System.

## Project Status

- **Level 1:** ✅ NocoDB frontend (database setup complete)
- **Level 2:** 📅 This backend (ready for implementation)
- **Level 3:** 🔜 Advanced features (planned)

## Prerequisites

- Node.js 18+ (check with `node --version`)
- npm 9+ (check with `npm --version`)
- PostgreSQL 14+ (via Docker: docker-compose up -d)

## Quick Start

### 1. Install Dependencies

```bash
cd backend
npm install
```

### 2. Setup Environment

```bash
cp .env.example .env
# Edit .env with your configuration
```

### 3. Run Database Migrations

```bash
npm run db:migrate
```

### 4. Seed Sample Data (Optional)

```bash
npm run db:seed
```

### 5. Start Development Server

```bash
npm run dev
```

API will be available at: http://localhost:3001

## Project Structure

```
backend/
├── src/
│   ├── config/              # Configuration
│   │   ├── database.js      # PostgreSQL connection
│   │   ├── logger.js        # Logging setup
│   │   └── environment.js   # Env validation
│   │
│   ├── controllers/         # Request handlers
│   │   ├── jobs.js         # Jobs CRUD
│   │   ├── candidates.js   # Candidates CRUD
│   │   ├── applications.js # Applications CRUD
│   │   ├── interviews.js   # Interview feedback
│   │   └── auth.js         # Authentication
│   │
│   ├── models/             # Database queries
│   │   ├── Job.js
│   │   ├── Candidate.js
│   │   ├── Application.js
│   │   └── Interview.js
│   │
│   ├── routes/             # API endpoints
│   │   ├── jobs.js
│   │   ├── candidates.js
│   │   ├── applications.js
│   │   ├── interviews.js
│   │   ├── auth.js
│   │   └── index.js        # Route aggregator
│   │
│   ├── middleware/         # Express middleware
│   │   ├── auth.js         # JWT verification
│   │   ├── validation.js   # Request validation
│   │   ├── errorHandler.js # Error handling
│   │   └── cors.js         # CORS configuration
│   │
│   ├── services/           # Business logic
│   │   ├── email.js        # SendGrid integration
│   │   ├── slack.js        # Slack webhooks
│   │   ├── validation.js   # Business rules
│   │   └── search.js       # Full-text search (Level 3+)
│   │
│   ├── utils/              # Helper functions
│   │   ├── logger.js       # Logging utility
│   │   ├── errors.js       # Custom error classes
│   │   ├── validators.js   # Input validation
│   │   └── formatters.js   # Response formatting
│   │
│   ├── migrations/         # Database schema
│   │   └── run.js         # Migration runner
│   │
│   ├── seeds/              # Sample data
│   │   └── index.js       # Seeder script
│   │
│   └── index.js           # App entry point
│
├── tests/                  # Test files (mirror src/)
│   ├── unit/
│   ├── integration/
│   └── e2e/
│
├── .env.example           # Environment template
├── package.json          # Dependencies
└── README.md            # This file
```

## API Endpoints

### Jobs Management
- `GET    /api/v1/jobs` - List all jobs
- `POST   /api/v1/jobs` - Create new job
- `GET    /api/v1/jobs/:id` - Get job details
- `PATCH  /api/v1/jobs/:id` - Update job
- `DELETE /api/v1/jobs/:id` - Delete job

### Candidates Management
- `GET    /api/v1/candidates` - List all candidates
- `POST   /api/v1/candidates` - Create new candidate
- `GET    /api/v1/candidates/:id` - Get candidate details
- `PATCH  /api/v1/candidates/:id` - Update candidate
- `DELETE /api/v1/candidates/:id` - Delete candidate

### Applications Management
- `GET    /api/v1/applications` - List applications (with filters)
- `POST   /api/v1/applications` - Submit application
- `GET    /api/v1/applications/:id` - Get application details
- `PATCH  /api/v1/applications/:id` - Update application status
- `DELETE /api/v1/applications/:id` - Delete application

### Interview Feedback
- `GET    /api/v1/interviews` - List all feedback
- `POST   /api/v1/interviews` - Add feedback
- `GET    /api/v1/interviews/:id` - Get feedback details
- `PATCH  /api/v1/interviews/:id` - Update feedback

### Authentication (Level 2+)
- `POST   /api/v1/auth/login` - User login
- `POST   /api/v1/auth/logout` - User logout
- `POST   /api/v1/auth/refresh` - Refresh JWT token

## Development Commands

```bash
# Start development server with hot-reload
npm run dev

# Run tests
npm run test

# Run tests in watch mode
npm run test:watch

# Lint code
npm run lint

# Database migrations
npm run db:migrate

# Seed database
npm run db:seed

# Reset database
npm run db:reset
```

## Database Queries

Example using the models:

```javascript
// In a controller
import { Job } from '../models/Job.js';

// Get all jobs
const jobs = await Job.findAll();

// Get job by ID
const job = await Job.findById(jobId);

// Create job
const newJob = await Job.create({
  title: 'Senior Developer',
  department: 'Engineering',
  // ... other fields
});

// Update job
const updated = await Job.update(jobId, {
  status: 'Closed'
});

// Delete job
await Job.delete(jobId);
```

## Authentication

Uses JWT (JSON Web Tokens) for authentication:

```javascript
// Login returns JWT token
POST /api/v1/auth/login
{
  "email": "user@company.com",
  "password": "password"
}

// Response:
{
  "token": "eyJhbGciOiJIUzI1NiIs...",
  "expiresIn": "24h",
  "user": { ... }
}

// Use token in headers:
Authorization: Bearer eyJhbGciOiJIUzI1NiIs...
```

## Error Handling

All endpoints follow consistent error response format:

```javascript
{
  "status": "error",
  "code": "NOT_FOUND",
  "message": "Job not found",
  "data": null,
  "timestamp": "2025-12-01T10:30:00Z"
}
```

Error codes:
- `VALIDATION_ERROR` - Input validation failed
- `NOT_FOUND` - Resource not found
- `UNAUTHORIZED` - Authentication failed
- `FORBIDDEN` - Permission denied
- `CONFLICT` - Resource already exists
- `INTERNAL_ERROR` - Server error

## Logging

Uses Pino logger for structured logging:

```javascript
import logger from '../utils/logger.js';

logger.info('Application started');
logger.warn('High memory usage');
logger.error('Database connection failed', error);
logger.debug('User query executed', { userId: 123 });
```

## Testing

```bash
# Run all tests
npm run test

# Run specific test file
npm run test -- tests/unit/models/Job.test.js

# Run with coverage
npm run test -- --coverage
```

## Environment Variables

See `.env.example` for all available options.

Key variables:
- `NODE_ENV` - Environment (development/production)
- `PORT` - Server port (default: 3001)
- `DATABASE_URL` - PostgreSQL connection
- `JWT_SECRET` - Secret for signing tokens
- `SENDGRID_API_KEY` - Email service
- `SLACK_WEBHOOK_*` - Slack integration

## Features by Level

### Level 1 (Current)
- ✅ Database schema
- ✅ NocoDB interface

### Level 2 (This Backend)
- 📅 REST API endpoints
- 📅 JWT authentication
- 📅 Role-based access control
- 📅 Email notifications (SendGrid)
- 📅 Slack notifications
- 📅 Advanced filtering & search

### Level 3 (Future)
- 🔜 Resume parsing
- 🔜 AI candidate matching
- 🔜 Document storage (S3)
- 🔜 Video interview integration
- 🔜 Advanced analytics

## Performance Optimization

### Database Level
- Indexes on frequently queried fields
- Connection pooling (configured in database.js)
- Query optimization and caching

### API Level
- Response pagination for large datasets
- Compression middleware
- Caching headers for static content

### Level 3 Enhancements
- Redis caching for frequently accessed data
- Full-text search with trigram indexes
- Database partitioning for large tables

## Security

- JWT token-based authentication
- Password hashing with bcryptjs
- CORS protection
- Helmet middleware for headers
- Input validation with Joi
- SQL injection prevention (parameterized queries)
- Rate limiting (to be added)

## Deployment

For production deployment:

1. Update `.env` with production values
2. Set `NODE_ENV=production`
3. Use proper database credentials
4. Enable SSL/TLS (via nginx reverse proxy)
5. Setup error tracking (Sentry)
6. Enable rate limiting
7. Setup monitoring and alerts

See [DEPLOYMENT-GUIDE.md](../docs/) for detailed instructions.

## Troubleshooting

### Port already in use
```bash
# Change PORT in .env
PORT=3002
```

### Database connection error
```bash
# Check PostgreSQL is running
docker-compose ps

# Verify DATABASE_URL in .env
echo $DATABASE_URL
```

### JWT errors
```bash
# Regenerate JWT_SECRET
openssl rand -base64 32
# Update in .env
```

## Learn More

- [Express Documentation](https://expressjs.com/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [JWT Introduction](https://jwt.io/introduction)
- [Pino Logger](https://getpino.io/)

## Contributing

1. Follow existing code style
2. Add tests for new features
3. Update documentation
4. Create pull request

## Support

For issues or questions, refer to the main project documentation in `/docs/`.

---

**Status:** Ready for Level 2 implementation
**Last Updated:** 2025-12-01
