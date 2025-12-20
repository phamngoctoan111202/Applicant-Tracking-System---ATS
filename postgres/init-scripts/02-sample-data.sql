-- ============================================================================
-- ATS Sample Data Script
-- Purpose: Populate database with realistic test data for Level 2 demo
-- Created: 2025-12-15
-- ============================================================================

-- Clear existing sample data if any
TRUNCATE TABLE "Interview_Feedback" CASCADE;
TRUNCATE TABLE "Applications" CASCADE;
TRUNCATE TABLE "Candidates" CASCADE;
TRUNCATE TABLE "Jobs" CASCADE;

-- ============================================================================
-- JOBS DATA (8 positions across different departments)
-- ============================================================================

INSERT INTO "Jobs" (
    id, title, department, description, location, job_type,
    salary_min, salary_max, salary_currency, status,
    required_skills, years_experience_min, years_experience_max,
    is_published, created_at, updated_at
) VALUES
-- Engineering positions
(
    gen_random_uuid(),
    'Senior React Developer',
    'Engineering',
    'We are seeking an experienced React developer to join our frontend team. You will be responsible for building scalable web applications, mentoring junior developers, and collaborating with design and backend teams to deliver exceptional user experiences.',
    'Remote',
    'Full-time',
    90000, 130000, 'USD',
    'Open',
    ARRAY['React', 'TypeScript', 'Node.js', 'Redux', 'CSS', 'Git'],
    5, 8,
    true,
    NOW() - INTERVAL '30 days',
    NOW() - INTERVAL '5 days'
),
(
    gen_random_uuid(),
    'Backend Engineer (Node.js)',
    'Engineering',
    'Join our backend team to build robust APIs and microservices. You will work with cutting-edge technologies, design scalable architectures, and ensure high performance and reliability of our systems.',
    'Hà Nội, Vietnam',
    'Full-time',
    70000, 100000, 'USD',
    'Open',
    ARRAY['Node.js', 'PostgreSQL', 'MongoDB', 'Docker', 'AWS', 'Microservices'],
    3, 6,
    true,
    NOW() - INTERVAL '25 days',
    NOW() - INTERVAL '3 days'
),
(
    gen_random_uuid(),
    'DevOps Engineer',
    'Engineering',
    'We need a DevOps engineer to streamline our deployment processes, manage cloud infrastructure, and ensure system reliability. Experience with Kubernetes, CI/CD, and monitoring tools is essential.',
    'TP. Hồ Chí Minh, Vietnam',
    'Full-time',
    80000, 120000, 'USD',
    'Open',
    ARRAY['AWS', 'Docker', 'Kubernetes', 'Terraform', 'CI/CD', 'Linux'],
    4, 7,
    true,
    NOW() - INTERVAL '20 days',
    NOW() - INTERVAL '2 days'
),

-- Product & Design
(
    gen_random_uuid(),
    'Product Manager',
    'Product',
    'Lead product strategy and roadmap for our core platform. You will work cross-functionally with engineering, design, and business teams to define features, prioritize development, and drive product success.',
    'Remote',
    'Full-time',
    100000, 140000, 'USD',
    'Open',
    ARRAY['Product Management', 'Agile', 'User Research', 'Analytics', 'Roadmapping'],
    5, 10,
    true,
    NOW() - INTERVAL '15 days',
    NOW() - INTERVAL '1 day'
),
(
    gen_random_uuid(),
    'UX/UI Designer',
    'Product',
    'Create beautiful, intuitive user interfaces and experiences. You will conduct user research, design wireframes and prototypes, and collaborate with developers to bring designs to life.',
    'Hà Nội, Vietnam',
    'Full-time',
    50000, 75000, 'USD',
    'Open',
    ARRAY['Figma', 'Adobe XD', 'UI Design', 'UX Research', 'Prototyping', 'User Testing'],
    2, 5,
    true,
    NOW() - INTERVAL '12 days',
    NOW()
),

-- Sales & Marketing
(
    gen_random_uuid(),
    'Sales Executive',
    'Sales',
    'Drive revenue growth by acquiring new customers and managing existing accounts. You will identify opportunities, conduct demos, negotiate contracts, and build long-term relationships.',
    'TP. Hồ Chí Minh, Vietnam',
    'Full-time',
    40000, 80000, 'USD',
    'Open',
    ARRAY['Sales', 'B2B', 'CRM', 'Negotiation', 'Presentation'],
    2, 5,
    true,
    NOW() - INTERVAL '10 days',
    NOW()
),
(
    gen_random_uuid(),
    'Digital Marketing Specialist',
    'Marketing',
    'Plan and execute digital marketing campaigns across multiple channels. You will manage SEO/SEM, social media, email marketing, and analyze campaign performance to optimize ROI.',
    'Remote',
    'Full-time',
    45000, 70000, 'USD',
    'Open',
    ARRAY['SEO', 'Google Ads', 'Facebook Ads', 'Content Marketing', 'Analytics', 'Email Marketing'],
    2, 4,
    true,
    NOW() - INTERVAL '8 days',
    NOW()
),

-- HR
(
    gen_random_uuid(),
    'Talent Acquisition Specialist',
    'HR',
    'Source, screen, and hire top talent across all departments. You will manage the full recruitment cycle, build candidate pipelines, and ensure excellent candidate experience.',
    'Hà Nội, Vietnam',
    'Full-time',
    35000, 55000, 'USD',
    'On Hold',
    ARRAY['Recruiting', 'ATS', 'LinkedIn Recruiting', 'Interviewing', 'HR'],
    2, 5,
    true,
    NOW() - INTERVAL '5 days',
    NOW()
);

-- ============================================================================
-- CANDIDATES DATA (25 diverse profiles)
-- ============================================================================

INSERT INTO "Candidates" (
    id, first_name, last_name, email, phone, location,
    current_title, current_company, years_experience,
    skills, education_level, education_details,
    linkedin_url, github_url, portfolio_url,
    status, source, rating, notes,
    created_at, updated_at
) VALUES
-- Tech candidates
(
    gen_random_uuid(),
    'Nguyễn', 'Văn An',
    'nguyenvanan@gmail.com', '+84-901-234-567', 'Hà Nội',
    'Senior Frontend Developer', 'FPT Software', 7,
    ARRAY['React', 'TypeScript', 'Redux', 'Next.js', 'CSS', 'Git'],
    'Bachelor', 'Computer Science, Hanoi University of Science and Technology, 2016',
    'https://linkedin.com/in/nguyenvanan', 'https://github.com/nguyenvanan', 'https://nguyenvanan.dev',
    'Active', 'LinkedIn', 5, 'Excellent React skills, strong communication',
    NOW() - INTERVAL '20 days', NOW() - INTERVAL '1 day'
),
(
    gen_random_uuid(),
    'Trần', 'Thị Bình',
    'tranthib@gmail.com', '+84-902-345-678', 'TP.HCM',
    'React Developer', 'TMA Solutions', 5,
    ARRAY['React', 'JavaScript', 'Node.js', 'MongoDB', 'Git'],
    'Bachelor', 'Software Engineering, HCMC University of Technology, 2018',
    'https://linkedin.com/in/tranthib', 'https://github.com/tranthib', NULL,
    'Active', 'Indeed', 4, 'Solid experience, good portfolio',
    NOW() - INTERVAL '18 days', NOW() - INTERVAL '2 days'
),
(
    gen_random_uuid(),
    'Lê', 'Minh Cường',
    'leminhcuong@gmail.com', '+84-903-456-789', 'Đà Nẵng',
    'Full Stack Developer', 'Nashtech', 4,
    ARRAY['React', 'Node.js', 'PostgreSQL', 'Docker', 'AWS'],
    'Bachelor', 'Information Technology, Da Nang University, 2019',
    'https://linkedin.com/in/leminhcuong', 'https://github.com/leminhcuong', 'https://cuongdev.com',
    'Active', 'Referral', 5, 'Great potential, referred by current employee',
    NOW() - INTERVAL '15 days', NOW() - INTERVAL '3 days'
),
(
    gen_random_uuid(),
    'Phạm', 'Thu Hà',
    'phamthuha@gmail.com', '+84-904-567-890', 'Hà Nội',
    'Backend Developer', 'Viettel', 6,
    ARRAY['Node.js', 'PostgreSQL', 'Redis', 'Docker', 'Kubernetes', 'Microservices'],
    'Master', 'Computer Science, Vietnam National University, 2017',
    'https://linkedin.com/in/phamthuha', 'https://github.com/phamthuha', NULL,
    'Active', 'LinkedIn', 5, 'Strong backend skills, microservices expert',
    NOW() - INTERVAL '22 days', NOW()
),
(
    gen_random_uuid(),
    'Hoàng', 'Văn Đức',
    'hoangvanduc@gmail.com', '+84-905-678-901', 'TP.HCM',
    'DevOps Engineer', 'VNG Corporation', 5,
    ARRAY['AWS', 'Docker', 'Kubernetes', 'Terraform', 'Jenkins', 'Monitoring'],
    'Bachelor', 'Computer Engineering, HCMC University of Technology, 2018',
    'https://linkedin.com/in/hoangvanduc', 'https://github.com/hoangvanduc', NULL,
    'Active', 'Website', 4, 'Good DevOps experience, familiar with AWS',
    NOW() - INTERVAL '17 days', NOW() - INTERVAL '1 day'
),
(
    gen_random_uuid(),
    'Vũ', 'Thị Em',
    'vuthiem@gmail.com', '+84-906-789-012', 'Hà Nội',
    'Junior React Developer', 'Fossil', 2,
    ARRAY['React', 'JavaScript', 'HTML', 'CSS', 'Git'],
    'Bootcamp', 'Full-stack Web Development, CodeGym, 2022',
    'https://linkedin.com/in/vuthiem', 'https://github.com/vuthiem', 'https://emvu-portfolio.netlify.app',
    'Active', 'Job Board', 3, 'Junior but eager to learn, good attitude',
    NOW() - INTERVAL '10 days', NOW() - INTERVAL '2 days'
),

-- Product & Design candidates
(
    gen_random_uuid(),
    'Đỗ', 'Minh Phương',
    'dominhphuong@gmail.com', '+84-907-890-123', 'Remote',
    'Senior Product Manager', 'Grab', 8,
    ARRAY['Product Management', 'Agile', 'Data Analytics', 'User Research', 'Roadmapping'],
    'MBA', 'Business Administration, National Economics University, 2015',
    'https://linkedin.com/in/dominhphuong', NULL, 'https://medium.com/@dominhphuong',
    'Active', 'LinkedIn', 5, 'Excellent PM with proven track record',
    NOW() - INTERVAL '12 days', NOW()
),
(
    gen_random_uuid(),
    'Bùi', 'Thị Giang',
    'buithigiang@gmail.com', '+84-908-901-234', 'Hà Nội',
    'Product Owner', 'Techcombank', 5,
    ARRAY['Product Management', 'Scrum', 'Jira', 'Analytics', 'Stakeholder Management'],
    'Bachelor', 'Business Administration, Foreign Trade University, 2018',
    'https://linkedin.com/in/buithigiang', NULL, NULL,
    'Active', 'Indeed', 4, 'Good product sense, banking domain expertise',
    NOW() - INTERVAL '14 days', NOW() - INTERVAL '1 day'
),
(
    gen_random_uuid(),
    'Ngô', 'Văn Hùng',
    'ngovanhung@gmail.com', '+84-909-012-345', 'Đà Nẵng',
    'UI/UX Designer', 'Hybrid Technologies', 4,
    ARRAY['Figma', 'Adobe XD', 'Sketch', 'Prototyping', 'User Research', 'UI Design'],
    'Bachelor', 'Graphic Design, Da Nang Architecture University, 2019',
    'https://linkedin.com/in/ngovanhung', NULL, 'https://behance.net/ngovanhung',
    'Active', 'Referral', 5, 'Creative designer, strong portfolio',
    NOW() - INTERVAL '11 days', NOW() - INTERVAL '2 days'
),
(
    gen_random_uuid(),
    'Trương', 'Thị Oanh',
    'truongthioanh@gmail.com', '+84-910-123-456', 'TP.HCM',
    'UX Designer', 'Shopee', 3,
    ARRAY['Figma', 'User Research', 'Wireframing', 'Usability Testing', 'Design Systems'],
    'Bachelor', 'Multimedia Design, RMIT Vietnam, 2020',
    'https://linkedin.com/in/truongthioanh', NULL, 'https://dribbble.com/truongthioanh',
    'Active', 'Website', 4, 'Good UX research skills, international education',
    NOW() - INTERVAL '9 days', NOW()
),

-- Sales & Marketing candidates
(
    gen_random_uuid(),
    'Đinh', 'Văn Kiên',
    'dinhvankien@gmail.com', '+84-911-234-567', 'TP.HCM',
    'Senior Sales Manager', 'ELSA Speak', 6,
    ARRAY['B2B Sales', 'SaaS', 'CRM', 'Salesforce', 'Negotiation'],
    'Bachelor', 'International Business, Foreign Trade University, 2017',
    'https://linkedin.com/in/dinhvankien', NULL, NULL,
    'Active', 'LinkedIn', 5, 'Top performer, exceeded quota 3 years in a row',
    NOW() - INTERVAL '13 days', NOW() - INTERVAL '1 day'
),
(
    gen_random_uuid(),
    'Mai', 'Thị Linh',
    'maithilinh@gmail.com', '+84-912-345-678', 'Hà Nội',
    'Account Executive', 'Base.vn', 4,
    ARRAY['Sales', 'B2B', 'Lead Generation', 'HubSpot', 'Presentation'],
    'Bachelor', 'Marketing, National Economics University, 2019',
    'https://linkedin.com/in/maithilinh', NULL, NULL,
    'Active', 'Indeed', 4, 'Strong closer, good at building relationships',
    NOW() - INTERVAL '16 days', NOW() - INTERVAL '2 days'
),
(
    gen_random_uuid(),
    'Cao', 'Văn Minh',
    'caovanminh@gmail.com', '+84-913-456-789', 'Remote',
    'Digital Marketing Manager', 'Tiki', 5,
    ARRAY['SEO', 'Google Ads', 'Facebook Ads', 'Content Marketing', 'Google Analytics'],
    'Bachelor', 'Marketing, HCMC University of Economics, 2018',
    'https://linkedin.com/in/caovanminh', NULL, 'https://caovanminh-blog.com',
    'Active', 'LinkedIn', 5, 'Proven ROI improvements, strong analytics skills',
    NOW() - INTERVAL '8 days', NOW()
),
(
    gen_random_uuid(),
    'Lý', 'Thị Nga',
    'lythinga@gmail.com', '+84-914-567-890', 'Hà Nội',
    'Marketing Specialist', 'VinID', 3,
    ARRAY['Social Media', 'Content Creation', 'SEO', 'Email Marketing', 'Canva'],
    'Bachelor', 'Journalism, Hanoi University, 2020',
    'https://linkedin.com/in/lythinga', NULL, NULL,
    'Active', 'Job Board', 3, 'Creative content creator, growing skills in digital',
    NOW() - INTERVAL '7 days', NOW() - INTERVAL '1 day'
),

-- Additional diverse candidates
(
    gen_random_uuid(),
    'John', 'Smith',
    'john.smith@gmail.com', '+1-555-123-4567', 'San Francisco, USA',
    'Staff Engineer', 'Meta', 10,
    ARRAY['React', 'TypeScript', 'System Design', 'Mentoring', 'Architecture'],
    'Master', 'Computer Science, Stanford University, 2013',
    'https://linkedin.com/in/johnsmith', 'https://github.com/johnsmith', 'https://johnsmith.tech',
    'Active', 'LinkedIn', 5, 'Exceptional candidate, FAANG experience',
    NOW() - INTERVAL '25 days', NOW() - INTERVAL '3 days'
),
(
    gen_random_uuid(),
    'Emily', 'Chen',
    'emily.chen@gmail.com', '+65-9123-4567', 'Singapore',
    'Product Designer', 'Shopee Singapore', 4,
    ARRAY['Figma', 'Design Systems', 'User Research', 'Prototyping', 'Accessibility'],
    'Bachelor', 'Interaction Design, NUS, 2019',
    'https://linkedin.com/in/emilychen', NULL, 'https://emilychen.design',
    'Active', 'Referral', 5, 'International experience, strong design systems knowledge',
    NOW() - INTERVAL '6 days', NOW()
),
(
    gen_random_uuid(),
    'Kenji', 'Tanaka',
    'kenji.tanaka@gmail.com', '+81-90-1234-5678', 'Tokyo, Japan',
    'DevOps Lead', 'Rakuten', 8,
    ARRAY['AWS', 'Kubernetes', 'Terraform', 'Python', 'Monitoring', 'Security'],
    'Bachelor', 'Computer Science, University of Tokyo, 2015',
    'https://linkedin.com/in/kenjitanaka', 'https://github.com/kenjitanaka', NULL,
    'Active', 'LinkedIn', 5, 'Expert in cloud infrastructure, strong leadership',
    NOW() - INTERVAL '19 days', NOW() - INTERVAL '2 days'
),
(
    gen_random_uuid(),
    'Sarah', 'Johnson',
    'sarah.johnson@gmail.com', '+44-7700-900123', 'London, UK',
    'Senior Product Manager', 'Deliveroo', 7,
    ARRAY['Product Strategy', 'Agile', 'Data-Driven Decision Making', 'Stakeholder Management'],
    'MBA', 'Business Administration, London Business School, 2016',
    'https://linkedin.com/in/sarahjohnson', NULL, 'https://medium.com/@sarahjohnson',
    'Active', 'LinkedIn', 5, 'Strategic thinker, international PM experience',
    NOW() - INTERVAL '4 days', NOW()
),
(
    gen_random_uuid(),
    'Phạm', 'Ngọc Toàn',
    'phamngoctoan@gmail.com', '+84-915-678-901', 'Hà Nội',
    'Junior Backend Developer', 'Startup XYZ', 1,
    ARRAY['Node.js', 'Express', 'MongoDB', 'Git', 'REST API'],
    'Bachelor', 'Software Engineering, Posts and Telecommunications Institute of Technology, 2023',
    'https://linkedin.com/in/phamngoctoan', 'https://github.com/phamngoctoan', NULL,
    'Active', 'Website', 3, 'Recent graduate, enthusiastic learner',
    NOW() - INTERVAL '3 days', NOW()
),
(
    gen_random_uuid(),
    'Võ', 'Thị Quỳnh',
    'vothiquynh@gmail.com', '+84-916-789-012', 'TP.HCM',
    'HR Generalist', 'Momo', 3,
    ARRAY['Recruiting', 'Onboarding', 'HR Operations', 'Employee Relations'],
    'Bachelor', 'Human Resources Management, University of Economics HCMC, 2020',
    'https://linkedin.com/in/vothiquynh', NULL, NULL,
    'Active', 'Indeed', 3, 'HR background, interested in talent acquisition',
    NOW() - INTERVAL '5 days', NOW() - INTERVAL '1 day'
),
(
    gen_random_uuid(),
    'Tạ', 'Văn Sơn',
    'tavanson@gmail.com', '+84-917-890-123', 'Hà Nội',
    'Sales Representative', 'VinFast', 2,
    ARRAY['Sales', 'Customer Service', 'CRM', 'Communication'],
    'Bachelor', 'Business Administration, Thang Long University, 2021',
    'https://linkedin.com/in/tavanson', NULL, NULL,
    'Active', 'Job Board', 3, 'Eager to move into B2B SaaS sales',
    NOW() - INTERVAL '2 days', NOW()
),
(
    gen_random_uuid(),
    'Nguyễn', 'Thị Tâm',
    'nguyenthitam@gmail.com', '+84-918-901-234', 'Đà Nẵng',
    'Content Creator', 'Freelance', 2,
    ARRAY['Content Writing', 'Social Media', 'SEO', 'Copywriting', 'WordPress'],
    'Bachelor', 'English Literature, Da Nang University, 2021',
    'https://linkedin.com/in/nguyenthitam', NULL, 'https://tamwriter.com',
    'Active', 'Website', 3, 'Creative writer, building digital marketing skills',
    NOW() - INTERVAL '1 day', NOW()
),
(
    gen_random_uuid(),
    'David', 'Lee',
    'david.lee@gmail.com', '+1-415-555-7890', 'Seattle, USA',
    'Full Stack Engineer', 'Amazon', 6,
    ARRAY['React', 'Node.js', 'AWS', 'PostgreSQL', 'TypeScript', 'GraphQL'],
    'Bachelor', 'Computer Science, University of Washington, 2017',
    'https://linkedin.com/in/davidlee', 'https://github.com/davidlee', 'https://davidlee.dev',
    'Active', 'LinkedIn', 5, 'Big tech experience, looking for startup opportunity',
    NOW() - INTERVAL '21 days', NOW() - INTERVAL '4 days'
),
(
    gen_random_uuid(),
    'Priya', 'Sharma',
    'priya.sharma@gmail.com', '+91-98765-43210', 'Bangalore, India',
    'QA Engineer', 'Infosys', 4,
    ARRAY['Test Automation', 'Selenium', 'Jest', 'API Testing', 'CI/CD'],
    'Bachelor', 'Computer Science, IIT Bangalore, 2019',
    'https://linkedin.com/in/priyasharma', 'https://github.com/priyasharma', NULL,
    'Active', 'LinkedIn', 4, 'Strong QA automation background',
    NOW() - INTERVAL '11 days', NOW()
),
(
    gen_random_uuid(),
    'Michael', 'Brown',
    'michael.brown@gmail.com', '+1-212-555-9876', 'New York, USA',
    'Data Analyst', 'Goldman Sachs', 3,
    ARRAY['Python', 'SQL', 'Tableau', 'Excel', 'Data Visualization', 'Statistics'],
    'Master', 'Data Science, Columbia University, 2020',
    'https://linkedin.com/in/michaelbrown', 'https://github.com/michaelbrown', 'https://michaelbrown-analytics.com',
    'Active', 'LinkedIn', 4, 'Finance background, strong analytical skills',
    NOW() - INTERVAL '6 days', NOW() - INTERVAL '1 day'
);

-- ============================================================================
-- APPLICATIONS DATA (40 applications across different stages)
-- ============================================================================

-- Get job IDs to use in applications
DO $$
DECLARE
    job_react uuid;
    job_backend uuid;
    job_devops uuid;
    job_pm uuid;
    job_designer uuid;
    job_sales uuid;
    job_marketing uuid;
BEGIN
    -- Get job IDs
    SELECT id INTO job_react FROM "Jobs" WHERE title = 'Senior React Developer';
    SELECT id INTO job_backend FROM "Jobs" WHERE title = 'Backend Engineer (Node.js)';
    SELECT id INTO job_devops FROM "Jobs" WHERE title = 'DevOps Engineer';
    SELECT id INTO job_pm FROM "Jobs" WHERE title = 'Product Manager';
    SELECT id INTO job_designer FROM "Jobs" WHERE title = 'UX/UI Designer';
    SELECT id INTO job_sales FROM "Jobs" WHERE title = 'Sales Executive';
    SELECT id INTO job_marketing FROM "Jobs" WHERE title = 'Digital Marketing Specialist';

    -- Applications for React Developer position (15 applications)
    INSERT INTO "Applications" (
        id, candidate_id, job_id, status, applied_date, rating, notes, created_at, updated_at
    )
    SELECT
        gen_random_uuid(),
        id,
        job_react,
        CASE
            WHEN row_number() OVER () <= 3 THEN 'New Application'
            WHEN row_number() OVER () <= 6 THEN 'CV Reviewed'
            WHEN row_number() OVER () <= 9 THEN 'Interview Scheduled'
            WHEN row_number() OVER () <= 12 THEN 'Interviewed'
            WHEN row_number() OVER () <= 14 THEN 'Offer Extended'
            ELSE 'Hired'
        END,
        NOW() - (row_number() OVER () || ' days')::interval,
        CASE
            WHEN row_number() OVER () <= 8 THEN NULL
            WHEN row_number() OVER () <= 12 THEN (3 + (random() * 2)::int)
            ELSE 5
        END,
        CASE
            WHEN row_number() OVER () <= 3 THEN 'New application received'
            WHEN row_number() OVER () <= 6 THEN 'CV reviewed, skills match requirements'
            WHEN row_number() OVER () <= 9 THEN 'Scheduled for technical interview'
            WHEN row_number() OVER () <= 12 THEN 'Interview completed, waiting for decision'
            WHEN row_number() OVER () <= 14 THEN 'Offer sent, negotiating terms'
            ELSE 'Accepted offer, starting next month'
        END,
        NOW() - (row_number() OVER () || ' days')::interval,
        NOW() - ((row_number() OVER () - 1) || ' days')::interval
    FROM "Candidates"
    WHERE email IN (
        'nguyenvanan@gmail.com', 'tranthib@gmail.com', 'leminhcuong@gmail.com',
        'vuthiem@gmail.com', 'john.smith@gmail.com', 'david.lee@gmail.com',
        'phamngoctoan@gmail.com', 'emily.chen@gmail.com', 'priya.sharma@gmail.com',
        'phamthuha@gmail.com', 'hoangvanduc@gmail.com', 'michael.brown@gmail.com',
        'kenji.tanaka@gmail.com', 'tavanson@gmail.com', 'nguyenthitam@gmail.com'
    )
    LIMIT 15;

    -- Applications for Backend Engineer position (10 applications)
    INSERT INTO "Applications" (
        id, candidate_id, job_id, status, applied_date, rating, notes, created_at, updated_at
    )
    SELECT
        gen_random_uuid(),
        id,
        job_backend,
        CASE
            WHEN row_number() OVER () <= 2 THEN 'New Application'
            WHEN row_number() OVER () <= 4 THEN 'CV Reviewed'
            WHEN row_number() OVER () <= 7 THEN 'Interview Scheduled'
            WHEN row_number() OVER () <= 9 THEN 'Interviewed'
            ELSE 'Rejected'
        END,
        NOW() - (row_number() OVER () || ' days')::interval,
        CASE WHEN row_number() OVER () <= 7 THEN NULL ELSE (2 + (random() * 2)::int) END,
        'Backend position application',
        NOW() - (row_number() OVER () || ' days')::interval,
        NOW() - ((row_number() OVER () - 1) || ' days')::interval
    FROM "Candidates"
    WHERE email IN (
        'phamthuha@gmail.com', 'leminhcuong@gmail.com', 'david.lee@gmail.com',
        'phamngoctoan@gmail.com', 'john.smith@gmail.com', 'tranthib@gmail.com',
        'nguyenvanan@gmail.com', 'kenji.tanaka@gmail.com', 'priya.sharma@gmail.com',
        'hoangvanduc@gmail.com'
    )
    LIMIT 10;

    -- Applications for DevOps position (5 applications)
    INSERT INTO "Applications" (
        id, candidate_id, job_id, status, applied_date, rating, notes, created_at, updated_at
    )
    SELECT
        gen_random_uuid(),
        id,
        job_devops,
        CASE
            WHEN row_number() OVER () <= 1 THEN 'New Application'
            WHEN row_number() OVER () <= 2 THEN 'CV Reviewed'
            WHEN row_number() OVER () <= 4 THEN 'Interview Scheduled'
            ELSE 'Interviewed'
        END,
        NOW() - (row_number() OVER () || ' days')::interval,
        NULL,
        'DevOps application',
        NOW() - (row_number() OVER () || ' days')::interval,
        NOW()
    FROM "Candidates"
    WHERE email IN (
        'hoangvanduc@gmail.com', 'kenji.tanaka@gmail.com', 'david.lee@gmail.com',
        'john.smith@gmail.com', 'phamthuha@gmail.com'
    )
    LIMIT 5;

    -- Applications for Product Manager (4 applications)
    INSERT INTO "Applications" (
        id, candidate_id, job_id, status, applied_date, rating, notes, created_at, updated_at
    )
    SELECT
        gen_random_uuid(),
        id,
        job_pm,
        CASE
            WHEN row_number() OVER () <= 1 THEN 'CV Reviewed'
            WHEN row_number() OVER () <= 2 THEN 'Interview Scheduled'
            ELSE 'Interviewed'
        END,
        NOW() - (row_number() OVER () || ' days')::interval,
        CASE WHEN row_number() OVER () <= 2 THEN NULL ELSE 4 END,
        'PM position application',
        NOW() - (row_number() OVER () || ' days')::interval,
        NOW()
    FROM "Candidates"
    WHERE email IN (
        'dominhphuong@gmail.com', 'buithigiang@gmail.com',
        'sarah.johnson@gmail.com', 'michael.brown@gmail.com'
    )
    LIMIT 4;

    -- Applications for Designer (3 applications)
    INSERT INTO "Applications" (
        id, candidate_id, job_id, status, applied_date, rating, notes, created_at, updated_at
    )
    SELECT
        gen_random_uuid(),
        id,
        job_designer,
        CASE
            WHEN row_number() OVER () <= 1 THEN 'New Application'
            WHEN row_number() OVER () <= 2 THEN 'CV Reviewed'
            ELSE 'Interview Scheduled'
        END,
        NOW() - (row_number() OVER () || ' days')::interval,
        NULL,
        'Designer application',
        NOW() - (row_number() OVER () || ' days')::interval,
        NOW()
    FROM "Candidates"
    WHERE email IN (
        'ngovanhung@gmail.com', 'truongthioanh@gmail.com', 'emily.chen@gmail.com'
    )
    LIMIT 3;

    -- Applications for Sales (2 applications)
    INSERT INTO "Applications" (
        id, candidate_id, job_id, status, applied_date, rating, notes, created_at, updated_at
    )
    SELECT
        gen_random_uuid(),
        id,
        job_sales,
        CASE WHEN row_number() OVER () = 1 THEN 'New Application' ELSE 'CV Reviewed' END,
        NOW() - (row_number() OVER () || ' days')::interval,
        NULL,
        'Sales application',
        NOW() - (row_number() OVER () || ' days')::interval,
        NOW()
    FROM "Candidates"
    WHERE email IN ('dinhvankien@gmail.com', 'maithilinh@gmail.com')
    LIMIT 2;

    -- Applications for Marketing (1 application)
    INSERT INTO "Applications" (
        id, candidate_id, job_id, status, applied_date, notes, created_at, updated_at
    )
    SELECT
        gen_random_uuid(),
        id,
        job_marketing,
        'New Application',
        NOW() - interval '1 day',
        'Digital marketing application',
        NOW() - interval '1 day',
        NOW()
    FROM "Candidates"
    WHERE email = 'caovanminh@gmail.com'
    LIMIT 1;

END $$;

-- ============================================================================
-- INTERVIEW FEEDBACK DATA (20 feedback records)
-- ============================================================================

INSERT INTO "Interview_Feedback" (
    id, application_id, interviewer_name, interviewer_email,
    interview_date, interview_type, rating, technical_skills_rating,
    communication_skills_rating, cultural_fit_rating,
    strengths, weaknesses, recommendation, notes,
    created_at, updated_at
)
SELECT
    gen_random_uuid(),
    a.id,
    CASE (random() * 4)::int
        WHEN 0 THEN 'Nguyễn Văn Hùng'
        WHEN 1 THEN 'Trần Thị Mai'
        WHEN 2 THEN 'Lê Minh Tuấn'
        WHEN 3 THEN 'Phạm Thu Hà'
        ELSE 'Hoàng Văn Nam'
    END,
    CASE (random() * 4)::int
        WHEN 0 THEN 'hungnv@company.com'
        WHEN 1 THEN 'maitt@company.com'
        WHEN 2 THEN 'tuanlm@company.com'
        WHEN 3 THEN 'hapt@company.com'
        ELSE 'namhv@company.com'
    END,
    a.updated_at + interval '1 day',
    CASE (random() * 2)::int
        WHEN 0 THEN 'Technical Interview'
        WHEN 1 THEN 'HR Interview'
        ELSE 'Final Interview'
    END,
    (3 + (random() * 2)::int),
    (3 + (random() * 2)::int),
    (3 + (random() * 2)::int),
    (3 + (random() * 2)::int),
    CASE (random() * 3)::int
        WHEN 0 THEN 'Strong technical skills, good problem-solving ability'
        WHEN 1 THEN 'Excellent communication, team player'
        WHEN 2 THEN 'Deep knowledge in required technologies'
        ELSE 'Quick learner, passionate about tech'
    END,
    CASE (random() * 3)::int
        WHEN 0 THEN 'Limited experience with some required tools'
        WHEN 1 THEN 'Needs improvement in system design'
        WHEN 2 THEN 'Salary expectations slightly high'
        ELSE 'Could be more confident in communication'
    END,
    CASE (random() * 2)::int
        WHEN 0 THEN 'Strongly Recommend'
        WHEN 1 THEN 'Recommend'
        ELSE 'Maybe'
    END,
    'Interview went well. Candidate demonstrated solid understanding of core concepts and showed enthusiasm for the role.',
    a.updated_at + interval '1 day',
    a.updated_at + interval '1 day'
FROM "Applications" a
WHERE a.status IN ('Interviewed', 'Offer Extended', 'Hired')
LIMIT 20;

-- ============================================================================
-- Verification queries
-- ============================================================================

-- Show summary statistics
DO $$
BEGIN
    RAISE NOTICE '====================================';
    RAISE NOTICE 'ATS Sample Data Summary';
    RAISE NOTICE '====================================';
    RAISE NOTICE 'Jobs created: %', (SELECT COUNT(*) FROM "Jobs");
    RAISE NOTICE 'Candidates created: %', (SELECT COUNT(*) FROM "Candidates");
    RAISE NOTICE 'Applications created: %', (SELECT COUNT(*) FROM "Applications");
    RAISE NOTICE 'Interview Feedbacks created: %', (SELECT COUNT(*) FROM "Interview_Feedback");
    RAISE NOTICE '====================================';
    RAISE NOTICE 'Applications by status:';
END $$;

SELECT
    status,
    COUNT(*) as count,
    ROUND(COUNT(*)::numeric / (SELECT COUNT(*) FROM "Applications")::numeric * 100, 1) as percentage
FROM "Applications"
GROUP BY status
ORDER BY count DESC;

-- Show jobs with application counts
SELECT
    j.title,
    j.department,
    j.status,
    COUNT(a.id) as application_count
FROM "Jobs" j
LEFT JOIN "Applications" a ON j.id = a.job_id
GROUP BY j.id, j.title, j.department, j.status
ORDER BY application_count DESC;

RAISE NOTICE 'Sample data loaded successfully!';
RAISE NOTICE 'You can now access NocoDB at http://localhost:8081';
RAISE NOTICE 'Next steps:';
RAISE NOTICE '1. Configure NocoDB Form View for Candidates table';
RAISE NOTICE '2. Configure NocoDB Webhooks for Applications table';
RAISE NOTICE '3. Setup SendGrid and Slack integrations in backend/.env';
RAISE NOTICE '4. Start backend service: cd backend && npm install && npm start';
