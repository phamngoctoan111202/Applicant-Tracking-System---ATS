-- ============================================================================
-- ATS Database Initialization Script
-- ============================================================================
-- This script runs automatically when PostgreSQL starts for the first time.
-- It sets up the database structure for Level 1.
--
-- Tables created:
-- - Jobs          (18 fields)
-- - Candidates    (20 fields)
-- - Applications  (20 fields)
-- - Interview_Feedback (19 fields)
-- ============================================================================

-- Enable required extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- ============================================================================
-- Jobs Table
-- ============================================================================
CREATE TABLE IF NOT EXISTS jobs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    title VARCHAR(255) NOT NULL,
    department VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    location VARCHAR(255) NOT NULL,
    job_type VARCHAR(50) NOT NULL,
    salary_min DECIMAL(10, 2),
    salary_max DECIMAL(10, 2),
    salary_currency VARCHAR(10),
    status VARCHAR(50) NOT NULL DEFAULT 'Open',
    required_skills TEXT[],
    years_experience_min INTEGER,
    years_experience_max INTEGER,
    created_by UUID,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_published BOOLEAN DEFAULT true,
    metadata JSONB,

    -- Constraints
    CONSTRAINT job_title_not_empty CHECK (length(title) > 0),
    CONSTRAINT job_description_not_empty CHECK (length(description) > 0),
    CONSTRAINT valid_salary_range CHECK (salary_min IS NULL OR salary_max IS NULL OR salary_min <= salary_max),
    CONSTRAINT valid_experience_range CHECK (years_experience_min IS NULL OR years_experience_max IS NULL OR years_experience_min <= years_experience_max)
);

-- Indexes for Jobs
CREATE INDEX idx_jobs_status ON jobs(status);
CREATE INDEX idx_jobs_created_at ON jobs(created_at DESC);
CREATE INDEX idx_jobs_department ON jobs(department);
CREATE INDEX idx_jobs_is_published ON jobs(is_published);

-- ============================================================================
-- Candidates Table
-- ============================================================================
CREATE TABLE IF NOT EXISTS candidates (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20),
    location VARCHAR(255),
    current_title VARCHAR(255),
    current_company VARCHAR(255),
    years_experience INTEGER,
    skills TEXT[],
    education_level VARCHAR(50),
    education_details TEXT,
    linkedin_url VARCHAR(500),
    github_url VARCHAR(500),
    portfolio_url VARCHAR(500),
    status VARCHAR(50) DEFAULT 'Active',
    source VARCHAR(50),
    rating INTEGER CHECK (rating >= 1 AND rating <= 5),
    notes TEXT,
    resume_attachment VARCHAR(500),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,

    -- Constraints
    CONSTRAINT candidate_first_name_not_empty CHECK (length(first_name) > 0),
    CONSTRAINT candidate_last_name_not_empty CHECK (length(last_name) > 0),
    CONSTRAINT candidate_email_not_empty CHECK (length(email) > 0)
);

-- Indexes for Candidates
CREATE INDEX idx_candidates_email ON candidates(email);
CREATE INDEX idx_candidates_status ON candidates(status);
CREATE INDEX idx_candidates_created_at ON candidates(created_at DESC);
CREATE INDEX idx_candidates_first_name ON candidates(first_name);
CREATE INDEX idx_candidates_last_name ON candidates(last_name);

-- ============================================================================
-- Applications Table
-- ============================================================================
CREATE TABLE IF NOT EXISTS applications (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    candidate_id UUID NOT NULL REFERENCES candidates(id) ON DELETE CASCADE,
    job_id UUID NOT NULL REFERENCES jobs(id) ON DELETE CASCADE,
    applied_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Applied',
    current_stage VARCHAR(100),
    rating INTEGER CHECK (rating >= 1 AND rating <= 5),
    salary_expectation DECIMAL(10, 2),
    availability_date DATE,
    interview_scheduled TIMESTAMP WITH TIME ZONE,
    interview_location VARCHAR(50),
    interview_notes TEXT,
    rejection_reason VARCHAR(255),
    last_activity_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    follow_up_date DATE,
    email_sent_count INTEGER DEFAULT 0,
    assignment_to UUID,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,

    -- Constraint
    CONSTRAINT unique_candidate_job_application UNIQUE(candidate_id, job_id)
);

-- Indexes for Applications
CREATE INDEX idx_applications_candidate_id ON applications(candidate_id);
CREATE INDEX idx_applications_job_id ON applications(job_id);
CREATE INDEX idx_applications_status ON applications(status);
CREATE INDEX idx_applications_applied_date ON applications(applied_date DESC);
CREATE INDEX idx_applications_interview_scheduled ON applications(interview_scheduled);

-- ============================================================================
-- Interview_Feedback Table
-- ============================================================================
CREATE TABLE IF NOT EXISTS interview_feedback (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    application_id UUID NOT NULL REFERENCES applications(id) ON DELETE CASCADE,
    interviewer_name VARCHAR(255) NOT NULL,
    interviewer_email VARCHAR(255),
    interview_date TIMESTAMP WITH TIME ZONE NOT NULL,
    interview_duration_minutes INTEGER,
    interview_type VARCHAR(50) NOT NULL,
    overall_rating INTEGER NOT NULL CHECK (overall_rating >= 1 AND overall_rating <= 5),
    technical_skills_rating INTEGER CHECK (technical_skills_rating >= 1 AND technical_skills_rating <= 5),
    communication_rating INTEGER CHECK (communication_rating >= 1 AND communication_rating <= 5),
    culture_fit_rating INTEGER CHECK (culture_fit_rating >= 1 AND culture_fit_rating <= 5),
    strengths TEXT,
    areas_improvement TEXT,
    questions_asked TEXT,
    candidate_questions TEXT,
    recommendation VARCHAR(50),
    next_steps TEXT,
    would_work_with_again BOOLEAN,
    recording_url VARCHAR(500),
    additional_notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,

    -- Constraint
    CONSTRAINT interviewer_name_not_empty CHECK (length(interviewer_name) > 0)
);

-- Indexes for Interview_Feedback
CREATE INDEX idx_interview_feedback_application_id ON interview_feedback(application_id);
CREATE INDEX idx_interview_feedback_interview_date ON interview_feedback(interview_date DESC);
CREATE INDEX idx_interview_feedback_interviewer_email ON interview_feedback(interviewer_email);

-- ============================================================================
-- Helper Functions & Triggers
-- ============================================================================

-- Update timestamp function
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Triggers to update updated_at
CREATE TRIGGER jobs_updated_at_trigger
BEFORE UPDATE ON jobs
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER candidates_updated_at_trigger
BEFORE UPDATE ON candidates
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER applications_updated_at_trigger
BEFORE UPDATE ON applications
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER interview_feedback_updated_at_trigger
BEFORE UPDATE ON interview_feedback
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();

-- ============================================================================
-- Useful Views for Level 1
-- ============================================================================

-- View: Application Pipeline (Status Summary)
CREATE OR REPLACE VIEW vw_application_pipeline AS
SELECT
    j.id as job_id,
    j.title as job_title,
    a.status,
    COUNT(a.id) as application_count,
    AVG(a.rating) as avg_rating
FROM applications a
JOIN jobs j ON a.job_id = j.id
GROUP BY j.id, j.title, a.status
ORDER BY j.title, a.status;

-- View: Candidate Applications Summary
CREATE OR REPLACE VIEW vw_candidate_applications AS
SELECT
    c.id as candidate_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(a.id) as total_applications,
    SUM(CASE WHEN a.status = 'Accepted' THEN 1 ELSE 0 END) as accepted_count,
    SUM(CASE WHEN a.status = 'Rejected' THEN 1 ELSE 0 END) as rejected_count,
    AVG(a.rating) as avg_rating
FROM candidates c
LEFT JOIN applications a ON c.id = a.candidate_id
GROUP BY c.id, c.first_name, c.last_name, c.email;

-- View: Interview Schedule
CREATE OR REPLACE VIEW vw_interview_schedule AS
SELECT
    a.id as application_id,
    c.first_name,
    c.last_name,
    j.title as job_title,
    a.interview_scheduled,
    a.interview_location,
    a.status
FROM applications a
JOIN candidates c ON a.candidate_id = c.id
JOIN jobs j ON a.job_id = j.id
WHERE a.interview_scheduled IS NOT NULL
AND a.interview_scheduled >= CURRENT_TIMESTAMP
ORDER BY a.interview_scheduled;

-- ============================================================================
-- Sample Data (Optional - comment out if not needed)
-- ============================================================================
-- Uncomment below to add sample data for testing

/*
-- Sample Jobs
INSERT INTO jobs (title, department, description, location, job_type, status, required_skills, years_experience_min)
VALUES
    ('Senior React Developer', 'Engineering', 'Looking for experienced React developer...', 'Remote', 'Full-time', 'Open', ARRAY['React', 'Node.js', 'PostgreSQL'], 5),
    ('Product Manager', 'Product', 'Lead our product strategy...', 'New York, NY', 'Full-time', 'Open', ARRAY['Product Strategy', 'Analytics'], 3);

-- Sample Candidates
INSERT INTO candidates (first_name, last_name, email, phone, location, current_title, years_experience, skills, education_level, status, source)
VALUES
    ('John', 'Smith', 'john.smith@email.com', '+1-555-0123', 'San Francisco', 'React Developer', 6, ARRAY['React', 'Node.js', 'AWS'], 'Bachelor', 'Active', 'LinkedIn'),
    ('Jane', 'Doe', 'jane.doe@email.com', '+1-555-0456', 'New York', 'Senior Engineer', 8, ARRAY['React', 'Java', 'AWS'], 'Master', 'Active', 'Referral');

-- Sample Applications
INSERT INTO applications (candidate_id, job_id, status, rating)
VALUES
    ((SELECT id FROM candidates WHERE email = 'john.smith@email.com'),
     (SELECT id FROM jobs WHERE title = 'Senior React Developer'),
     'Interview', 5),
    ((SELECT id FROM candidates WHERE email = 'jane.doe@email.com'),
     (SELECT id FROM jobs WHERE title = 'Product Manager'),
     'Screening', 4);
*/

-- ============================================================================
-- Permissions (Optional - adjust as needed for your role-based access)
-- ============================================================================
-- For Level 2+, you can add role-based permissions here
-- Example:
-- GRANT SELECT, INSERT, UPDATE ON jobs TO nocodb_user;
-- GRANT SELECT, INSERT, UPDATE ON candidates TO nocodb_user;
-- GRANT SELECT, INSERT, UPDATE ON applications TO nocodb_user;
-- GRANT SELECT, INSERT, UPDATE ON interview_feedback TO nocodb_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO nocodb_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO nocodb_user;

-- ============================================================================
-- Database Statistics
-- ============================================================================
-- Initialize statistics for query optimization
ANALYZE jobs;
ANALYZE candidates;
ANALYZE applications;
ANALYZE interview_feedback;

-- ============================================================================
-- Initialization Complete
-- ============================================================================
-- Database is ready for NocoDB to connect and display the tables
