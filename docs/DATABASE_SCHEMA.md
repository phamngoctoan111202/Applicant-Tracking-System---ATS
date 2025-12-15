# Database Schema Documentation

Complete specification for the ATS database design. This schema is designed to support Level 1 through Level 3 features without major refactoring.

## Table of Contents
1. [Overview](#overview)
2. [Core Tables](#core-tables)
3. [Field Specifications](#field-specifications)
4. [Relationships](#relationships)
5. [Indexes & Performance](#indexes--performance)
6. [NocoDB Setup Guide](#nocodb-setup-guide)

## Overview

The database consists of 4 core tables with strategic field design to support future enhancements:

| Table | Purpose | Fields | Records (Typical) |
|-------|---------|--------|-------------------|
| Jobs | Job positions | 18 | Hundreds |
| Candidates | Applicant profiles | 20 | Thousands |
| Applications | Job applications | 20 | Thousands |
| Interview_Feedback | Interview notes | 19 | Thousands |

**Design Principles:**
- All IDs are UUID (not integer) for scalability
- Timestamps track creation and modification
- Status fields support workflow automation
- Relationship fields link tables together
- JSON fields for flexible metadata (Level 2+)
- Prepared for file attachments (Level 3+)

## Core Tables

### 1. Jobs Table

Stores job positions and requirements.

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| id | UUID | Yes | Primary key, auto-generate |
| title | Text | Yes | Job title (e.g., "Senior React Developer") |
| department | Select | Yes | Options: Engineering, Sales, HR, Marketing, Operations |
| description | LongText | Yes | Full job description and requirements |
| location | Text | Yes | Job location (e.g., "Remote", "New York, NY") |
| job_type | Select | Yes | Options: Full-time, Part-time, Contract, Temporary |
| salary_min | Number | No | Minimum salary in USD |
| salary_max | Number | No | Maximum salary in USD |
| salary_currency | Select | No | Options: USD, EUR, VND, GBP, JPY |
| status | Select | Yes | Options: Open, Closed, On Hold, Draft |
| required_skills | MultiSelect | Yes | Tags for required skills (e.g., React, Node.js, PostgreSQL) |
| years_experience_min | Number | No | Minimum years of experience required |
| years_experience_max | Number | No | Maximum years of experience |
| created_by | User | No | Creator user ID (for Level 2+) |
| created_at | DateTime | Yes | Timestamp of creation, auto-set |
| updated_at | DateTime | Yes | Timestamp of last update, auto-update |
| is_published | Checkbox | No | Whether job is public (default: true) |
| metadata | JSON | No | Custom fields for Level 2+ (e.g., team_size, reporting_to) |

**Example Record:**
```
{
  "title": "Senior React Developer",
  "department": "Engineering",
  "description": "We're looking for...",
  "location": "Remote",
  "job_type": "Full-time",
  "salary_min": 120000,
  "salary_max": 180000,
  "status": "Open",
  "required_skills": ["React", "Node.js", "PostgreSQL", "AWS"],
  "years_experience_min": 5,
  "created_at": "2025-12-01T10:00:00Z"
}
```

### 2. Candidates Table

Stores applicant information.

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| id | UUID | Yes | Primary key, auto-generate |
| first_name | Text | Yes | First name |
| last_name | Text | Yes | Last name |
| email | Email | Yes | Unique email address |
| phone | Text | No | Phone number with country code |
| location | Text | No | Current location |
| current_title | Text | No | Current job title |
| current_company | Text | No | Current employer |
| years_experience | Number | No | Total years of experience |
| skills | MultiSelect | No | Tags for skills (e.g., React, Java, AWS) |
| education_level | Select | No | Options: High School, Bachelor, Master, PhD, Bootcamp |
| education_details | LongText | No | University, degree, graduation year |
| linkedin_url | Text | No | LinkedIn profile URL |
| github_url | Text | No | GitHub profile URL |
| portfolio_url | Text | No | Portfolio or personal website |
| status | Select | No | Options: Active, Inactive, Archived, Blacklisted |
| source | Select | No | Options: LinkedIn, Indeed, Referral, Website, Agency, Job Board |
| rating | Rating | No | 1-5 star rating of candidate quality |
| notes | LongText | No | Internal notes about candidate |
| resume_attachment | Attachment | No | Resume/CV file attachment (Level 3+) |
| created_at | DateTime | Yes | Timestamp of creation, auto-set |
| updated_at | DateTime | Yes | Timestamp of last update, auto-update |

**Example Record:**
```
{
  "first_name": "John",
  "last_name": "Smith",
  "email": "john.smith@email.com",
  "phone": "+1-555-0123",
  "location": "San Francisco, CA",
  "current_title": "React Developer",
  "current_company": "Tech Corp",
  "years_experience": 6,
  "skills": ["React", "Node.js", "PostgreSQL", "AWS"],
  "education_level": "Bachelor",
  "linkedin_url": "https://linkedin.com/in/johnsmith",
  "status": "Active",
  "source": "LinkedIn",
  "rating": 5,
  "notes": "Excellent React developer, strong communication",
  "created_at": "2025-11-28T14:30:00Z"
}
```

### 3. Applications Table

Stores job applications (links Candidates to Jobs).

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| id | UUID | Yes | Primary key, auto-generate |
| candidate_id | Lookup | Yes | Foreign key to Candidates |
| job_id | Lookup | Yes | Foreign key to Jobs |
| applied_date | DateTime | Yes | When candidate applied, auto-set |
| status | Select | Yes | Options: Applied, Screening, Interview, Offer, Rejected, Accepted, Withdrawn |
| current_stage | Select | No | Options: Application Review, Phone Screen, Technical Interview, Final Interview, Reference Check, Offer |
| rating | Rating | No | 1-5 star rating from recruiter |
| salary_expectation | Number | No | Expected salary |
| availability_date | Date | No | When candidate can start |
| interview_scheduled | DateTime | No | Scheduled interview time |
| interview_location | Select | No | Options: Remote, In-person, Hybrid |
| interview_notes | LongText | No | Notes from interview (populated by Interview_Feedback table) |
| rejection_reason | Select | No | Options: Not qualified, Better candidate, Rejected by candidate, No fit |
| last_activity_date | DateTime | No | Auto-update on any activity |
| follow_up_date | DateTime | No | When to follow up with candidate |
| email_sent_count | Number | No | Track number of emails sent (auto-increment) |
| assignment_to | User | No | Assigned recruiter/hiring manager (for Level 2+) |
| tags | MultiSelect | No | Tags for organization (e.g., "Priority", "For Discussion") |
| created_at | DateTime | Yes | Timestamp of creation, auto-set |
| updated_at | DateTime | Yes | Timestamp of last update, auto-update |

**Example Record:**
```
{
  "candidate_id": "john_smith_uuid",
  "job_id": "senior_react_uuid",
  "applied_date": "2025-12-01T09:00:00Z",
  "status": "Interview",
  "current_stage": "Technical Interview",
  "rating": 5,
  "salary_expectation": 150000,
  "availability_date": "2026-01-15",
  "interview_scheduled": "2025-12-05T14:00:00Z",
  "interview_location": "Remote",
  "last_activity_date": "2025-12-02T10:30:00Z",
  "follow_up_date": "2025-12-10T00:00:00Z"
}
```

### 4. Interview_Feedback Table

Stores interview notes and feedback.

| Field | Type | Required | Notes |
|-------|------|----------|-------|
| id | UUID | Yes | Primary key, auto-generate |
| application_id | Lookup | Yes | Foreign key to Applications |
| interviewer_name | Text | Yes | Name of person conducting interview |
| interviewer_email | Email | No | Email of interviewer |
| interview_date | DateTime | Yes | When interview took place |
| interview_duration_minutes | Number | No | Duration of interview in minutes |
| interview_type | Select | Yes | Options: Phone Screen, Technical, Behavioral, Final, Reference Check |
| overall_rating | Rating | Yes | 1-5 star overall rating |
| technical_skills_rating | Rating | No | 1-5 rating for technical ability |
| communication_rating | Rating | No | 1-5 rating for communication |
| culture_fit_rating | Rating | No | 1-5 rating for culture fit |
| strengths | LongText | No | Key strengths observed |
| areas_improvement | LongText | No | Areas where candidate could improve |
| questions_asked | LongText | No | Questions used in interview |
| candidate_questions | LongText | No | Questions candidate asked |
| recommendation | Select | No | Options: Strong Hire, Hire, Maybe, Pass, Strong Pass |
| next_steps | LongText | No | Recommended next steps |
| would_work_with_again | Checkbox | No | Whether interviewer would work with candidate again |
| recording_url | Text | No | URL to video recording (Level 3+) |
| additional_notes | LongText | No | Any additional notes or observations |
| created_at | DateTime | Yes | Timestamp of creation, auto-set |
| updated_at | DateTime | Yes | Timestamp of last update, auto-update |

**Example Record:**
```
{
  "application_id": "application_uuid",
  "interviewer_name": "Jane Manager",
  "interviewer_email": "jane@company.com",
  "interview_date": "2025-12-05T14:00:00Z",
  "interview_duration_minutes": 60,
  "interview_type": "Technical",
  "overall_rating": 4,
  "technical_skills_rating": 5,
  "communication_rating": 4,
  "culture_fit_rating": 3,
  "strengths": "Excellent React knowledge, problem-solving skills",
  "areas_improvement": "Limited experience with DevOps, needs to work on project estimation",
  "recommendation": "Hire",
  "would_work_with_again": true,
  "created_at": "2025-12-05T16:00:00Z"
}
```

## Field Specifications

### Data Types Reference

| Type | Usage | Example |
|------|-------|---------|
| UUID | Primary keys, unique IDs | `f47ac10b-58cc-4372-a567-0e02b2c3d479` |
| Text | Short text (< 255 chars) | "John Smith", "San Francisco" |
| LongText | Extended text (> 255 chars) | Job descriptions, interview notes |
| Email | Email addresses with validation | "john@company.com" |
| Number | Numeric values | Salary: 150000, Years: 5 |
| Date | Calendar date only | "2025-12-05" |
| DateTime | Full timestamp | "2025-12-05T14:00:00Z" |
| Select | Single choice from options | "Open", "Rejected", "Hired" |
| MultiSelect | Multiple choices | "React", "Node.js", "AWS" |
| Checkbox | Boolean true/false | true, false |
| Rating | 1-5 star rating | 4, 5 |
| User | User reference (for Level 2+) | User ID from auth system |
| Attachment | File upload | Resume.pdf |
| JSON | Flexible data structure | `{"team_size": 5, "reports_to": "VP Engineering"}` |
| Lookup | Foreign key reference | Link to another table |

### Field Relationships

```
Jobs (1) ──→ (Many) Applications
              ↓
        Candidates

Applications (1) ──→ (Many) Interview_Feedback
```

## Relationships

### Job ↔ Application
- One job can have many applications
- Many candidates can apply to the same job
- Enables tracking applicants per job position

### Candidate ↔ Application
- One candidate can have multiple applications
- Enables viewing all jobs a candidate applied for
- Used for preventing duplicate applications

### Application ↔ Interview_Feedback
- One application can have multiple interviews
- Tracks entire interview process for one application
- Multiple interviewers can provide feedback

## Indexes & Performance

### Recommended Indexes (Added in Level 2+ API layer)

```sql
-- Lookup optimization
CREATE INDEX idx_applications_candidate_id ON applications(candidate_id);
CREATE INDEX idx_applications_job_id ON applications(job_id);
CREATE INDEX idx_interview_feedback_application_id ON interview_feedback(application_id);

-- Search optimization
CREATE INDEX idx_candidates_email ON candidates(email);
CREATE INDEX idx_candidates_status ON candidates(status);
CREATE INDEX idx_applications_status ON applications(status);

-- Date-based queries
CREATE INDEX idx_applications_applied_date ON applications(applied_date);
CREATE INDEX idx_interview_feedback_interview_date ON interview_feedback(interview_date);

-- Full-text search (Level 3+)
CREATE INDEX idx_candidates_fulltext ON candidates USING GIN (
  to_tsvector('english', first_name || ' ' || last_name || ' ' || skills)
);
```

## NocoDB Setup Guide

### Creating Tables in NocoDB

#### 1. Create Jobs Table

1. In your NocoDB base, click **"New Table"**
2. Name: `Jobs`
3. Add fields in this order:

| Field Name | Type | Notes |
|------------|------|-------|
| title | SingleLineText | Required |
| department | SingleSelect | Options: Engineering, Sales, HR, Marketing, Operations |
| description | LongText | Required |
| location | SingleLineText | Required |
| job_type | SingleSelect | Options: Full-time, Part-time, Contract, Temporary |
| salary_min | Number | Decimal |
| salary_max | Number | Decimal |
| salary_currency | SingleSelect | Options: USD, EUR, VND, GBP, JPY |
| status | SingleSelect | Options: Open, Closed, On Hold, Draft |
| required_skills | MultiSelect | Add as you see fit |
| years_experience_min | Number | Integer |
| years_experience_max | Number | Integer |
| created_by | User | - |
| created_at | DateTime | Default: now |
| updated_at | DateTime | Default: now, Allow Editing |
| is_published | Checkbox | - |
| metadata | JSON | - |

#### 2. Create Candidates Table

1. Click **"New Table"**
2. Name: `Candidates`
3. Add all fields from the Candidates section above

#### 3. Create Applications Table

1. Click **"New Table"**
2. Name: `Applications`
3. Add all fields from the Applications section above
4. For `candidate_id` and `job_id`, use **Lookup** type and link to respective tables

#### 4. Create Interview_Feedback Table

1. Click **"New Table"**
2. Name: `Interview_Feedback`
3. Add all fields from the Interview_Feedback section above
4. For `application_id`, use **Lookup** type linking to Applications

### Creating Relationships

After creating tables, establish relationships:

1. In **Applications** table:
   - Add `candidate_id` field → Type: **Lookup** → Link to **Candidates (id)**
   - Add `job_id` field → Type: **Lookup** → Link to **Jobs (id)**

2. In **Interview_Feedback** table:
   - Add `application_id` field → Type: **Lookup** → Link to **Applications (id)**

### Adding Views

For each table, create views:

1. **Grid View** - Default table layout
2. **Kanban View** - For workflow status visualization
3. **Form View** - For data entry forms
4. **Gallery View** - For visual browsing (especially useful for candidates with photos)

See [VIEWS_GUIDE.md](VIEWS_GUIDE.md) for detailed view setup.

## Level 2+ Schema Extensions

These fields are prepared but not implemented in Level 1:

### Jobs Table (Level 2+)
- `interview_process_steps` - Multi-step interview workflow definition
- `hiring_manager_id` - User reference
- `auto_email_template` - Email template for communications
- `slack_channel_id` - Slack integration

### Applications Table (Level 2+)
- `internal_comments` - Private notes visible only to hiring team
- `pipeline_version` - Track schema changes
- `document_parsed_data` - Resume/CV extraction (Level 3+)

### Interview_Feedback Table (Level 2+)
- `video_recording_url` - Recorded interview (Level 3+)
- `ai_sentiment_analysis` - AI-generated sentiment (Level 3+)

## Backup & Migration

See [DATABASE-MIGRATION-GUIDE.md](DATABASE-MIGRATION-GUIDE.md) for:
- Exporting schema
- Backing up data
- Migrating to Level 2+
- Zero-downtime migrations

## Performance Considerations

### Level 1
- No complex queries needed
- NocoDB handles all performance

### Level 2+
- Add indexes for frequently queried fields
- Consider caching with Redis
- Implement API pagination for large result sets

### Level 3+
- Full-text search indexes
- Partitioning for very large tables (100k+ records)
- Archive old applications

For detailed performance optimization, see [SCALABILITY-CHECKLIST.md](SCALABILITY-CHECKLIST.md).
