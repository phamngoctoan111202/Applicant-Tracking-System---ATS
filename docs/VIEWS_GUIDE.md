# NocoDB Views Guide

This guide explains how to create and configure different views in NocoDB for the ATS system.

## Table of Contents
1. [Views Overview](#views-overview)
2. [Grid View Setup](#grid-view-setup)
3. [Kanban View Setup](#kanban-view-setup)
4. [Form View Setup](#form-view-setup)
5. [Gallery View Setup](#gallery-view-setup)
6. [View Customization](#view-customization)
7. [Access Control (Level 2+)](#access-control-level-2)

## Views Overview

NocoDB supports multiple view types for different use cases:

| View Type | Best For | Example |
|-----------|----------|---------|
| Grid | Data entry, browsing, filtering | Jobs table, list of all candidates |
| Kanban | Workflow visualization | Application pipeline (Applied → Offer → Hired) |
| Form | Data entry forms | New job posting, candidate application |
| Gallery | Visual browsing | Candidate profiles with photos |

## Grid View Setup

The Grid view is the default and most versatile.

### 1. Create Grid View for Jobs Table

1. Open the **Jobs** table in NocoDB
2. Click **"+"** next to view tabs or select **"Add New View"**
3. Choose **"Grid View"**
4. Name it: `All Jobs` or `Jobs Grid`

### 2. Configure Grid Columns

1. Click the **"Fields"** button (icon with columns)
2. Toggle columns to show/hide:
   - **Show**: id, title, department, location, status, job_type, salary_min, salary_max
   - **Hide**: metadata, created_by (less critical for browsing)

### 3. Sort and Filter

**Add Sorting:**
1. Click **"Sort"** button
2. Add sort by: `status` (Ascending) then `created_at` (Descending)
   - This shows "Open" jobs first, then most recent

**Add Filtering:**
1. Click **"Filter"** button
2. Add filter: `is_published` equals `true`
   - Only show published jobs

3. Add another filter: `status` is not `Closed`
   - Hide closed positions

### 4. Configure Field Display

For numeric fields (salary), set column width:
1. Hover over column header
2. Right-click → **"Column Width"** → Set to "Auto" or specific width
3. For Text fields, set to "Auto" for readability

### Example Jobs Grid View
```
View Name: All Jobs
Columns: id, title, department, location, status, salary_min, salary_max
Sorts: status ↑, created_at ↓
Filters: is_published = true AND status != Closed
```

---

## Kanban View Setup

Kanban view is perfect for visualizing the application workflow.

### 1. Create Kanban View for Applications

1. Open the **Applications** table
2. Click **"New View"** → **"Kanban View"**
3. Name it: `Application Pipeline`

### 2. Configure Kanban Columns

1. When creating the Kanban view, NocoDB asks: **"Group By Field"**
2. Select: **`status`** (the workflow status field)
3. Click **"Create View"**

NocoDB will automatically create columns for each status:
- Applied
- Screening
- Interview
- Offer
- Rejected
- Accepted
- Withdrawn

### 3. Customize Kanban Display

1. Click **"Fields"** to select which info shows on cards:
   - **Required**:
     - Candidate name (from linked Candidates table)
     - Job title (from linked Jobs table)
   - **Optional**:
     - Rating, salary_expectation, interview_scheduled

2. Click **"Settings"** (gear icon):
   - **Title Field**: Set to candidate name or id
   - **Cover Image**: Leave blank for Level 1
   - **Hide Empty Columns**: Check to hide status with no applications

### 4. Drag and Drop Workflow

1. Drag cards between columns to update application status
2. Status updates automatically when dropped
3. NocoDB timestamp updates `updated_at` field automatically

### 5. Add Grouping and Sorting (Optional)

1. Click **"Sort"** button
2. Add sort by: `interview_scheduled` or `rating`
   - Shows most promising candidates first

**Example Kanban Configuration:**
```
View Name: Application Pipeline
Group By: status
Cards Show: candidate name, job title, rating, interview_scheduled
Sorts: rating ↓ (highest first)
Hidden Columns: metadata, internal_comments
```

---

## Form View Setup

Form view is ideal for data entry and new application submissions.

### 1. Create Form View for Candidates

1. Open the **Candidates** table
2. Click **"New View"** → **"Form View"**
3. Name it: `New Candidate Form`

### 2. Organize Form Fields

1. NocoDB shows all fields in form
2. Rearrange fields by dragging:
   - **Section 1 - Basic Info**:
     - first_name, last_name, email, phone
   - **Section 2 - Professional**:
     - current_title, current_company, years_experience
   - **Section 3 - Skills & Education**:
     - skills, education_level, education_details
   - **Section 4 - Links & Notes**:
     - linkedin_url, github_url, portfolio_url
     - notes, status, source, rating

### 3. Configure Field Settings

1. Click **"Customize"** or field settings:
   - **Required Fields**: first_name, last_name, email
   - **Optional Fields**: All others

2. For MultiSelect fields (skills):
   - Set dropdown options matching your tech stack
   - Examples: React, Node.js, Python, Java, AWS, Docker, PostgreSQL

### 4. Add Form Description

1. Click **"Form Settings"** or **"Description"**
2. Add helpful text:
   ```
   Please provide candidate information below.
   All fields marked with * are required.
   ```

### 5. Share Form (Level 2+)

1. Click **"Share"** button
2. Generate public form link for external applications
3. Share link with job boards or email

**Example Candidate Form:**
```
Form Name: New Candidate Form
Required Fields: first_name, last_name, email
Field Order:
  - Personal (name, email, phone)
  - Professional (title, company, experience)
  - Skills (skills, education, education_level)
  - Links (linkedin, github, portfolio)
  - Additional (notes, source)
```

---

## Gallery View Setup

Gallery view displays records visually, great for browsing candidates.

### 1. Create Gallery View for Candidates

1. Open the **Candidates** table
2. Click **"New View"** → **"Gallery View"**
3. Name it: `Candidate Gallery`

### 2. Configure Gallery

1. When creating, select:
   - **Title Field**: Display field name (e.g., "first_name" + "last_name")
   - **Cover Image**: Leave empty for now (for Level 3+)

2. Click **"Fields"** to customize card content:
   - **Show**: email, phone, current_title, skills, rating, status
   - **Hide**: metadata, linkedin_url (clickable in full record)

### 3. Gallery Cards Display

Each card shows:
```
┌─────────────────────────┐
│ John Smith              │  ← Title
├─────────────────────────┤
│ john@email.com          │  ← Email
│ +1-555-0123             │  ← Phone
│ React Developer         │  ← Current Title
│ React, Node.js, AWS     │  ← Skills
│ Rating: ★★★★★          │  ← Rating
│ Status: Active          │  ← Status
└─────────────────────────┘
```

### 4. Add Filtering

1. Click **"Filter"** button
2. Add filter: `status` equals `Active`
   - Shows only active candidates

3. Add sorting: `rating` descending
   - Highest-rated candidates first

### 5. Search Within Gallery

1. Use search bar at top to find candidates by name, email, or skills

**Example Gallery Configuration:**
```
View Name: Candidate Gallery
Title: first_name + ' ' + last_name
Cards Show: email, phone, current_title, skills, rating, status
Filter: status = "Active"
Sort: rating ↓
```

---

## View Customization

### 1. Conditional Formatting (Level 2+ Feature)

Format cells based on conditions:

**Example - Applications Table Kanban:**
- Cards with status "Offer" → Highlight in green
- Cards with rating < 2 → Highlight in red
- Cards overdue for follow-up → Highlight in yellow

*Note: Requires Level 2 API layer or NocoDB Pro*

### 2. Field Grouping

Create multiple groups in a single view:

**Example - Applications Grid with Grouping:**
1. Click **"Group"** button
2. Group by: `job_id` (to group applications by job)
3. Secondary group by: `status` (then by status within each job)

### 3. Saved Filters & Views

Create multiple views for different roles:

**Recruiter View:**
- Applications table → "New Leads" view
  - Shows only "Applied" and "Screening" status
  - Sorted by applied_date descending

**Hiring Manager View:**
- Applications table → "Interview Schedule" view
  - Shows only status "Interview"
  - Displays interview_scheduled, interview_location
  - Sorted by interview_scheduled ascending

### 4. Field Formatting

Configure how fields display:

**For Dates:**
- Format: "Dec 1, 2025" or "2025-12-01"
- Set timezone-aware for distributed teams

**For Numbers:**
- Salary fields: Show as currency ($ or €)
- Rating fields: Show as stars (★★★★★)

**For Status/Select:**
- Color-code options
- Examples:
  - "Open" = Green
  - "Closed" = Gray
  - "On Hold" = Yellow

---

## Access Control (Level 2+)

Configure view permissions for different roles.

### 1. Role-Based Views

Create separate views for each role:

**HR Manager:**
- Jobs table: "All Jobs" view (full access)
- Candidates table: "All Candidates" view
- Applications table: "Full Pipeline" view
- Interview_Feedback: "All Feedback" view

**Recruiter:**
- Jobs table: "Open Jobs" view (status = Open)
- Candidates table: "My Candidates" view (assigned to them)
- Applications table: "My Applications" view (assigned to them)
- Interview_Feedback: "My Interviews" view

**Hiring Manager:**
- Applications table: "Interview Schedule" view (current_stage = Interview)
- Interview_Feedback: "My Feedback" view (where they're interviewer)

**Interviewer:**
- Applications table: "Scheduled Interviews" view (assigned interviews)
- Interview_Feedback: "Interview Form" view (form for entering feedback)

### 2. View Access (Requires NocoDB Teams - Level 2+)

1. Click **"Share"** on view
2. Set permissions:
   - "Can View"
   - "Can Edit"
   - "Can Edit & Delete"
3. Share with user email or role

### 3. Read-Only Views

Create read-only views for stakeholders:
1. Create view
2. Share with "Can View" permission only
3. Hide edit buttons

---

## Best Practices

### For Level 1 Implementation

1. **Create at least 3 views per table:**
   - Grid: All records
   - Kanban: Workflow visualization (for Applications)
   - Form: Data entry

2. **Use clear view names:**
   - ✅ "All Jobs", "Open Positions", "Job Details Form"
   - ❌ "View 1", "v2", "jobs_grid_v3"

3. **Organize fields logically:**
   - Critical fields first
   - Less-used fields at end
   - Use sections/headers where possible

4. **Set up basic filtering:**
   - Hide inactive records
   - Focus on relevant status
   - Pre-filter for specific roles (Level 2+)

### For Level 2+ Expansion

1. **Create role-specific views:**
   - Each user role gets custom views
   - Hide sensitive data from viewer roles
   - Show only assigned records to recruiters

2. **Add automation:**
   - Auto-populate fields when status changes
   - Auto-send emails when interview scheduled
   - Send Slack notifications for status updates

3. **Performance optimization:**
   - For tables with 10k+ records, use filters
   - Create indexes on frequently filtered fields
   - Archive old records

---

## Quick Reference: View Configuration Checklist

### Grid View Checklist
- [ ] All required columns visible
- [ ] Unnecessary columns hidden
- [ ] Sorting configured (primary + secondary)
- [ ] Filters applied (hide inactive/archived)
- [ ] Column widths optimized for readability
- [ ] Search enabled for quick lookup

### Kanban View Checklist
- [ ] Grouped by status field
- [ ] Card title shows key identifier
- [ ] Card body shows relevant fields
- [ ] Cards color-coded by status
- [ ] Empty columns hidden (if desired)
- [ ] Drag-and-drop enabled for workflow

### Form View Checklist
- [ ] Required fields marked clearly
- [ ] Fields organized by logical sections
- [ ] Helpful instructions/descriptions added
- [ ] MultiSelect options complete (skills, etc.)
- [ ] Date fields configured correctly
- [ ] Form can be shared publicly (Level 2+)

### Gallery View Checklist
- [ ] Title field displays full name/identifier
- [ ] Key info visible on cards
- [ ] Filters applied for relevant subset
- [ ] Sorting shows most important first
- [ ] Card size appropriate for reading

## Troubleshooting

### View not showing latest records
1. Click **"Refresh"** button
2. Clear browser cache (Cmd+Shift+Delete / Ctrl+Shift+Delete)
3. Restart NocoDB container

### Kanban cards not updating status
1. Check field is of type "Select"
2. Verify status options exist
3. Ensure user has edit permissions

### Gallery view not displaying correctly
1. Verify title field is selected
2. Check field width in gallery settings
3. Try different card size (small/medium/large)

### Performance slow with large dataset
1. Add filters to show only relevant records
2. Create indexes (Level 2+ via API)
3. Hide unnecessary columns
4. Consider archiving old records

For more help, see [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md) for field references.
