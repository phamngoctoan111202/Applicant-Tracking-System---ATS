# HR User Guide - ATS System

Welcome! This guide will help HR team members use the ATS system effectively for day-to-day recruitment tasks.

---

## Table of Contents
1. [Getting Started](#getting-started)
2. [Managing Job Postings](#managing-job-postings)
3. [Reviewing Applications](#reviewing-applications)
4. [Scheduling Interviews](#scheduling-interviews)
5. [Managing Candidates](#managing-candidates)
6. [Using Filters and Views](#using-filters-and-views)
7. [Understanding Automation](#understanding-automation)
8. [Tips and Best Practices](#tips-and-best-practices)

---

## Getting Started

### Logging In
1. Open your browser
2. Go to: http://localhost:8081 (or your company's ATS URL)
3. Enter your email and password
4. Click **Sign In**

### Dashboard Overview
After logging in, you'll see:
- **Left Sidebar**: List of tables (Jobs, Candidates, Applications, Interviews)
- **Main Area**: Table view with data
- **Top Bar**: Add records, filter, sort, share options

---

## Managing Job Postings

### Creating a New Job Opening

1. **Click on "Jobs" table** in left sidebar
2. **Click "+ Add Record"** button (top right)
3. **Fill in job details:**

   | Field | Description | Example |
   |-------|-------------|---------|
   | Title | Job position name | "Senior React Developer" |
   | Department | Team/division | Engineering, Marketing, Sales |
   | Description | Full job description | Paste from job spec document |
   | Location | Work location | Remote, New York, Hybrid |
   | Job Type | Employment type | Full-time, Part-time, Contract |
   | Salary Min | Minimum salary | 90000 |
   | Salary Max | Maximum salary | 130000 |
   | Salary Currency | Currency code | USD, EUR, GBP |
   | Required Skills | Skills needed | React, TypeScript, Node.js |
   | Years Experience Min | Minimum experience | 3 |
   | Years Experience Max | Maximum experience | 8 |
   | Status | Job status | Open, Closed, On Hold |
   | Is Published | Visible to public | ✓ (checked) |

4. **Click "Save"**

**✅ Job is now live!** Candidates can apply.

### Editing a Job Posting

1. Click on "Jobs" table
2. Find the job you want to edit
3. Click on the row to expand
4. Edit any field
5. Changes save automatically

### Closing a Job Opening

1. Find the job in Jobs table
2. Change **Status** to "Closed"
3. Uncheck **Is Published**
4. Save

**Note:** This removes the job from public view.

---

## Reviewing Applications

### Viewing New Applications

1. **Click on "Applications" table**
2. **Sort by "Created At"** (most recent first)
3. **Filter by Status = "New Application"**

You'll see:
- Candidate name
- Email and phone
- Job applied for
- Resume link
- Application date

### Reviewing a Resume

1. Click on application row to expand
2. Click the **Resume URL** link
3. Resume opens in new tab
4. Review qualifications

### Updating Application Status

**Important:** Each status change triggers automatic emails/Slack notifications!

#### Step-by-Step:

1. **Open application** (click row)
2. **Change Status** dropdown:
   - New Application → **CV Reviewed**
3. **Add notes** (optional):
   - Click "Notes" field
   - Type your comments: "Strong React skills, good culture fit"
4. **Save**

**What happens automatically:**
- ✉️ Email sent to candidate (status update)
- 💬 Slack notification to #recruitment channel

### Status Workflow

Follow this standard workflow:

```
New Application
    ↓
CV Reviewed (after reviewing resume)
    ↓
Interview Scheduled (after scheduling interview)
    ↓
Interviewed (after interview completed)
    ↓
Offer Extended (if moving forward)
    ↓
Hired (after accepting offer)
```

Alternative endings:
- **Rejected** - Not moving forward
- **Withdrawn** - Candidate withdrew

---

## Scheduling Interviews

### Method 1: From Applications Table

1. **Open Applications table**
2. **Find candidate** to interview
3. **Change status to "Interview Scheduled"**
4. **Fill in interview details:**
   - Interview Date: `2025-12-20`
   - Interview Time: `2:00 PM`
   - Interview Location: `Google Meet` or `Office - Room 3B`
   - Interviewer: `Sarah Chen`
5. **Save**

**Automatic actions:**
- ✉️ Interview invitation sent to candidate
- 💬 Slack notification to team and interviewer
- 📅 Interview added to Interviews table

### Method 2: Direct in Interviews Table

1. **Click "Interviews" table**
2. **Click "+ Add Record"**
3. **Fill in details:**
   ```
   Candidate: [Select from dropdown]
   Application: [Select from dropdown]
   Interview Date: 2025-12-20
   Interview Time: 2:00 PM
   Location: Video Call - Google Meet
   Interviewer: Sarah Chen
   Interview Type: Technical
   Status: Scheduled
   ```
4. **Save**

### Recording Interview Feedback

**After the interview:**

1. **Open Interviews table**
2. **Find the interview record**
3. **Click to expand**
4. **Add feedback in "Notes" field:**
   ```
   Technical Skills: 8/10
   Communication: 9/10
   Culture Fit: 9/10

   Strengths:
   - Excellent React knowledge
   - Strong problem-solving
   - Great team player

   Concerns:
   - Limited backend experience

   Recommendation: Move to offer stage
   ```
5. **Change Status to "Completed"**
6. **Save**

**Then update Application:**
1. Go to Applications table
2. Find candidate's application
3. Change status to "Interviewed"
4. Add summary in notes

---

## Managing Candidates

### Viewing All Candidates

1. **Click "Candidates" table**
2. View all applicant information:
   - Contact details
   - LinkedIn profiles
   - Resume links
   - Skills

### Adding Candidate Manually

Sometimes candidates email directly instead of using form:

1. **Click "+ Add Record" in Candidates table**
2. **Fill in manually:**
   ```
   First Name: Jane
   Last Name: Smith
   Email: jane.smith@example.com
   Phone: +1-555-0199
   LinkedIn URL: https://linkedin.com/in/janesmith
   Resume URL: [Upload or paste link]
   ```
3. **Save**

**Then create application:**
1. Go to Applications table
2. Click "+ Add Record"
3. Link to candidate and job
4. Set status to "New Application"

### Searching for Candidates

**By name:**
1. Click search box (top of table)
2. Type name: "John"
3. Results filter instantly

**By skills:**
1. Click Filter icon
2. Add filter: `Skills contains "React"`
3. Apply

**By location:**
1. Click Filter icon
2. Add filter: `Location = "New York"`
3. Apply

---

## Using Filters and Views

### Creating a Custom View

**Example: "Engineering Applications"**

1. **Click "+ Create View"** (top right)
2. **Choose "Grid View"**
3. **Name it:** "Engineering Applications"
4. **Add filters:**
   - Department = Engineering
   - Status ≠ Rejected
   - Status ≠ Withdrawn
5. **Save**

**Now you have a saved view!** Click it anytime to see engineering applications.

### Useful Filters

**Active Candidates:**
```
Status = "New Application" OR
Status = "CV Reviewed" OR
Status = "Interview Scheduled" OR
Status = "Interviewed"
```

**This Week's Interviews:**
```
Interview Date >= [Today]
Interview Date <= [Today + 7 days]
Status = "Scheduled"
```

**Urgent Reviews:**
```
Status = "New Application"
Created At >= [Today - 3 days]
```

### Sorting Data

1. **Click column header** to sort
   - First click: Ascending (A→Z)
   - Second click: Descending (Z→A)
   - Third click: Remove sort

**Common sorts:**
- Applications by date (newest first)
- Candidates by name (alphabetical)
- Jobs by status (open first)

---

## Understanding Automation

### What Happens Automatically?

The system sends automated communications without manual work:

#### When Application Submitted
**Triggers:**
- ✉️ Confirmation email to candidate
- 💬 Slack notification: "New application received"

#### When Status Changed to "Interview Scheduled"
**Triggers:**
- ✉️ Interview invitation to candidate (with details)
- 💬 Slack notification: "Interview scheduled"

#### When Status Changed to "Offer Extended"
**Triggers:**
- ✉️ Offer letter email to candidate
- 💬 Slack notification: "Offer extended!"

#### When Status Changed to "Hired"
**Triggers:**
- ✉️ Welcome email to new hire
- 💬 Slack notification: "New hire! 🎉"

#### When Status Changed to "Rejected"
**Triggers:**
- ✉️ Professional rejection email
- 💬 Slack notification (internal only)

### What You Need to Do

**You only need to:**
1. Review applications
2. Update status
3. Add interview details

**System handles:**
- All email communications
- Slack notifications
- Status tracking
- Reminders

---

## Tips and Best Practices

### Daily Routine

**Morning (15 minutes):**
1. Check Applications table for new submissions
2. Review overnight applications
3. Check today's interviews in Interviews table
4. Check Slack #recruitment for updates

**Throughout Day:**
1. Update statuses as you review
2. Add notes after phone screens
3. Schedule interviews
4. Respond to urgent candidates (if needed)

**End of Day (10 minutes):**
1. Clear "New Application" backlog
2. Prepare tomorrow's interviews
3. Follow up on pending offers

### Communication Guidelines

**When to send manual emails:**
- Complex scheduling changes
- Salary negotiations
- Custom questions/answers

**When system handles it:**
- Application confirmations
- Standard status updates
- Interview invitations
- Offer letters
- Rejection notices

### Note-Taking Best Practices

**In Applications table, use Notes for:**
- Resume highlights
- Phone screen summary
- Red flags or concerns
- Interview recommendations

**Example format:**
```
RESUME REVIEW (12/15):
- 7 years React experience
- Previously at Google
- Strong portfolio
- Salary expectation: $140k
Recommend: Phone screen

PHONE SCREEN (12/16 - Sarah):
- Excellent communication
- Looking for remote work
- Available to start Feb 1
- Very interested in role
Recommend: Technical interview

TECHNICAL INTERVIEW (12/18 - Mike):
- Solved coding challenge well
- Good system design thinking
- Team fit looks strong
Recommend: Offer at $135k
```

### Managing High Volume

**During high-volume hiring:**

1. **Use batch actions:**
   - Select multiple rows
   - Change status for all at once
   - Add bulk notes

2. **Create views:**
   - "Urgent Reviews" (older than 3 days)
   - "This Week's Interviews"
   - "Pending Offers"

3. **Set reminders:**
   - Use Slack reminders
   - Add calendar events
   - Check dashboard daily

### Collaborating with Team

**Multiple recruiters:**
1. Assign owner field to each application
2. Use comments for team discussion
3. @mention colleagues in notes
4. Use Slack for quick questions

**With hiring managers:**
1. Share specific views (filtered by department)
2. Grant read-only access
3. Schedule weekly review meetings
4. Use Interview Feedback table for input

---

## Common Tasks - Quick Reference

### Task: Move candidate through full workflow
```
1. Application arrives (automatic emails sent)
2. You: Review resume → Change to "CV Reviewed"
3. You: Schedule interview → Change to "Interview Scheduled", add details
4. You: After interview → Change to "Interviewed", add notes
5. You: Make offer → Change to "Offer Extended", add salary
6. You: Accept offer → Change to "Hired"
```

### Task: Reject a candidate politely
```
1. Open application
2. Change status to "Rejected"
3. Add internal note explaining reason
4. Save (automatic professional email sent)
```

### Task: Find all candidates with specific skill
```
1. Go to Candidates table
2. Click Filter icon
3. Add filter: Skills contains "Python"
4. Apply
```

### Task: Export data for reporting
```
1. Open desired table/view
2. Click "..." menu (top right)
3. Select "Download as CSV"
4. Open in Excel/Google Sheets
```

### Task: Share job opening link
```
1. Go to Candidates table
2. Click "Form" view (if created)
3. Click "Share" button
4. Copy public URL
5. Share URL with applicants or post on job boards
```

---

## Getting Help

### Technical Issues

**Can't log in:**
- Contact IT support
- Check if services are running
- Try different browser

**Data not saving:**
- Check internet connection
- Refresh page
- Try again in few minutes

**Email not sending:**
- Check with admin (might be SendGrid issue)
- Use Slack instead
- Send manual email if urgent

### Questions About Process

**Not sure what status to use:**
- Follow standard workflow above
- Ask team lead
- When in doubt, add detailed notes

**Candidate asking about status:**
- Check current status in system
- All status changes trigger emails
- If they didn't receive email, check spam folder

**Need to customize email template:**
- Contact technical team
- Provide desired changes
- Currently templates are in backend code

---

## Keyboard Shortcuts

- `Ctrl/Cmd + K` - Quick search
- `Ctrl/Cmd + F` - Find in table
- `Ctrl/Cmd + Z` - Undo last change
- `Esc` - Close expanded record
- `Enter` - Save and close
- `Tab` - Next field
- `Shift + Tab` - Previous field

---

## FAQs

**Q: Can I delete an application?**
A: Yes, but better to mark as "Withdrawn" or "Rejected" for records.

**Q: How do I reopen a closed job?**
A: Change Status to "Open" and check "Is Published".

**Q: Can candidates apply to multiple jobs?**
A: Yes! Each creates separate application record.

**Q: What if candidate uploads wrong resume?**
A: They can resubmit, or you can email them requesting correct file.

**Q: How long is data stored?**
A: Indefinitely unless manually deleted. Recommend archiving old data yearly.

**Q: Can I see who made changes?**
A: Yes, NocoDB tracks modification history. Click "..." menu → "Audit Log".

**Q: How do I bulk update salaries for all jobs?**
A: Select multiple jobs → Bulk edit → Update salary fields.

**Q: Can I add custom fields?**
A: Yes! Tables are fully customizable. Click "+" to add columns.

---

**Need more help?** Contact your ATS administrator or IT support team.

**Happy recruiting! 🎯**
