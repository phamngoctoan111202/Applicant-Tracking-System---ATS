# Automation Guide - Email & Slack Integration

This guide covers setting up email and Slack automations for the ATS system in Level 1 and beyond.

## Table of Contents
1. [Automation Overview](#automation-overview)
2. [Level 1: Basic Automation (NocoDB)](#level-1-basic-automation-nocodb)
3. [Level 2: Advanced Automation (Backend API)](#level-2-advanced-automation-backend-api)
4. [Email Automation Setup](#email-automation-setup)
5. [Slack Integration Setup](#slack-integration-setup)
6. [Troubleshooting](#troubleshooting)

## Automation Overview

### Automation Timeline

| Feature | Level | Implementation | Trigger |
|---------|-------|-----------------|---------|
| Email notifications | 2 | SendGrid API | Status change, interview scheduled |
| Slack notifications | 2 | Slack Webhooks | Application status, new candidate |
| Auto-follow-up reminders | 2 | Backend cron job | Manual or scheduled |
| AI candidate matching | 3 | ML pipeline | New application received |
| Resume parsing | 3 | Document processing | Candidate attachment uploaded |
| Workflow automation | 3 | Multi-step workflows | Complex business logic |

### Current Limitations (Level 1)

NocoDB Level 1 has limited native automation:
- ✅ Field relationships (auto-link records)
- ✅ Lookup fields (auto-populate from linked records)
- ✅ Rollup fields (auto-calculate sums/counts)
- ✅ Formula fields (auto-compute values)
- ❌ Email triggers (requires Level 2 backend)
- ❌ Slack notifications (requires Level 2 backend)
- ❌ Conditional logic (requires Level 2 backend)

---

## Level 1: Basic Automation (NocoDB)

### 1. Auto-Populate Field Values Using Formulas

**Use Case:** Auto-calculate days since application

1. Open **Applications** table
2. Create new field: `days_since_applied`
3. Field Type: **Formula**
4. Formula: `round(now() - DATEONLY(applied_date))`

Result: Shows "42" for an application from 42 days ago

### 2. Auto-Calculate Counts Using Rollup

**Use Case:** Show how many applications per job

1. Open **Jobs** table
2. Create new field: `application_count`
3. Field Type: **Rollup**
4. Select: `Applications` → Count

Result: Each job shows total applications received

**Repeat for candidates:**
1. Open **Candidates** table
2. Create field: `total_applications`
3. Rollup: `Applications` → Count

### 3. Auto-Update Timestamp

All tables should have `updated_at` field:

1. Field Type: **DateTime**
2. Properties:
   - **Default**: `now()`
   - **Allow Editing**: ✓ Check this
   - **Update on Edit**: ✓ Check this

This auto-updates whenever a record is modified.

### 4. Linked Records Auto-Populate

**Use Case:** When you link a candidate to a job application

1. Open **Applications** table
2. Add field `candidate_id` (type: **Link**)
3. Link to **Candidates** table
4. Create field `job_id` (type: **Link**)
5. Link to **Jobs** table

Now when you create an application:
- Link to candidate
- Link to job
- NocoDB auto-creates the relationship

### 5. Lookup Fields Display Linked Data

**Use Case:** Show candidate name directly in Applications view

1. Open **Applications** table
2. Create field: `candidate_name`
3. Field Type: **Lookup**
4. Lookup Table: **Candidates**
5. Lookup Field: `first_name` + `last_name`

Now Applications shows full candidate name without switching tables.

### Example Level 1 Automation Setup

```
Jobs Table:
├── Fields:
│   ├── title, department, location (text)
│   ├── status (select)
│   ├── required_skills (multi-select)
│   ├── application_count (rollup) ← Auto-counts linked applications
│   └── updated_at (datetime with auto-update)

Candidates Table:
├── Fields:
│   ├── first_name, last_name, email (text)
│   ├── skills (multi-select)
│   ├── total_applications (rollup) ← Auto-counts linked applications
│   └── updated_at (datetime with auto-update)

Applications Table:
├── Fields:
│   ├── candidate_id (link to Candidates)
│   ├── job_id (link to Jobs)
│   ├── candidate_name (lookup from candidate_id)
│   ├── job_title (lookup from job_id)
│   ├── status (select)
│   ├── days_since_applied (formula) ← Auto-calculated
│   └── updated_at (datetime with auto-update)

Interview_Feedback Table:
├── Fields:
│   ├── application_id (link to Applications)
│   ├── interviewer details...
│   └── updated_at (datetime with auto-update)
```

---

## Level 2: Advanced Automation (Backend API)

These features require implementing the Node.js/Express backend from the plan.

### Architecture for Level 2

```
Applications Table (NocoDB)
    ↓ (Status updated: "Interview")
    ↓
Webhook Trigger (Level 2)
    ↓
Node.js Backend Service
    ├── 1. Send Email (SendGrid)
    ├── 2. Send Slack Notification
    └── 3. Schedule Follow-up Reminder

NocoDB Updates Records
    ↓
Backend Listens to Changes
    ↓
Automations Execute
```

### Prerequisites for Level 2

1. **SendGrid Account** (for email)
   - Free tier: 100 emails/day
   - Paid tier: Unlimited

2. **Slack Workspace** (for notifications)
   - Create incoming webhooks
   - Get webhook URLs

3. **Node.js Backend** (not yet implemented)
   - Express server
   - Webhook listener
   - Email/Slack integration

---

## Email Automation Setup

### Part 1: SendGrid Account Setup (Level 2+ Prerequisite)

#### 1. Create SendGrid Account

1. Go to https://sendgrid.com
2. Sign up for free account
3. Verify email address

#### 2. Create API Key

1. Log in to SendGrid
2. Go to **Settings** → **API Keys**
3. Click **"Create API Key"**
4. Name it: `ATS_Application`
5. Permissions:
   - ✓ Mail Send (restricted)
   - ✓ Template (read)
6. Copy the API key

#### 3. Verify Sender Email

1. Go to **Settings** → **Sender Authentication**
2. Add sender email: `noreply@yourcompany.com` or use your domain
3. Follow verification steps (add DNS records if using custom domain)

#### 4. Create Email Templates (Optional but Recommended)

1. Go to **Marketing** → **Email Templates**
2. Create template: "New Application Received"
   ```html
   <h2>Hi {{candidate_name}},</h2>
   <p>Thank you for applying to the {{job_title}} position!</p>
   <p>We've received your application and will review it shortly.</p>
   <p>We'll be in touch within 2-3 weeks.</p>
   <p>Best regards,<br>Our Hiring Team</p>
   ```

3. Create template: "Interview Scheduled"
   ```html
   <h2>Hi {{candidate_name}},</h2>
   <p>Great news! We'd like to schedule an interview for {{job_title}}.</p>
   <p><strong>Date & Time:</strong> {{interview_date}}</p>
   <p><strong>Location:</strong> {{interview_location}}</p>
   <p><strong>Interviewer:</strong> {{interviewer_name}}</p>
   <p>Please reply to confirm your availability.</p>
   ```

### Part 2: Backend Integration (Level 2+)

Once the Level 2 backend is implemented, configure these email workflows:

#### Email Trigger 1: Application Received

**Trigger:** When `status` changes to "Applied"

**Actions:**
1. Send email to candidate: "Thank you for applying"
2. Send email to recruiter: "New application received"
3. Log activity in `Applications.email_sent_count`

**Code (Pseudocode for Level 2):**
```javascript
// Webhook receives application status change
app.post('/webhooks/application-status', async (req, res) => {
  const { application, status } = req.body;

  if (status === 'Applied') {
    // Send thank you email to candidate
    await sendEmail({
      to: application.candidate_email,
      templateId: 'new_application_received',
      data: {
        candidate_name: application.candidate_name,
        job_title: application.job_title
      }
    });

    // Send notification to recruiter
    await sendEmail({
      to: 'recruiter@company.com',
      subject: 'New Application Received',
      text: `${application.candidate_name} applied for ${application.job_title}`
    });
  }

  res.json({ success: true });
});
```

#### Email Trigger 2: Interview Scheduled

**Trigger:** When `interview_scheduled` timestamp is set

**Actions:**
1. Send interview details to candidate
2. Add calendar invitation (ICS format)
3. Remind interviewer 24 hours before

#### Email Trigger 3: Follow-up Reminder

**Trigger:** When `follow_up_date` reaches today

**Actions:**
1. Send reminder email to recruiter: "Follow up with [candidate]"
2. Increment `email_sent_count`

---

## Slack Integration Setup

### Part 1: Slack Workspace Setup

#### 1. Create Slack Workspace (if needed)

1. Go to https://slack.com
2. Create workspace or use existing
3. Get workspace URL: `https://yourworkspace.slack.com`

#### 2. Create Channels

Create dedicated channels for ATS notifications:

1. **#ats-new-applications** - New applicant alerts
   ```
   Notifications when candidates apply
   Purpose: "Track new applications to all open positions"
   ```

2. **#ats-interviews** - Interview scheduling
   ```
   Notifications when interviews scheduled
   Purpose: "Interview schedule and updates"
   ```

3. **#ats-hiring** - General hiring updates (private, for team only)
   ```
   Purpose: "General hiring and recruiting updates"
   ```

#### 3. Create Incoming Webhooks

1. Go to **Apps** → Search for **"Incoming Webhooks"**
2. Click **"Add to Slack"**
3. Select channel: `#ats-new-applications`
4. Copy the webhook URL:
   ```
   https://hooks.slack.com/services/YOUR/WEBHOOK/URL
   ```

5. Repeat for other channels:
   - `#ats-interviews`: Get webhook URL
   - `#ats-hiring`: Get webhook URL

#### 4. Store Webhook URLs in Environment

Update `.env`:
```bash
SLACK_WEBHOOK_NEW_APPS=https://hooks.slack.com/services/YOUR/WEBHOOK/URL1
SLACK_WEBHOOK_INTERVIEWS=https://hooks.slack.com/services/YOUR/WEBHOOK/URL2
SLACK_WEBHOOK_HIRING=https://hooks.slack.com/services/YOUR/WEBHOOK/URL3
```

### Part 2: Backend Integration (Level 2+)

#### Slack Notification 1: New Application

**Trigger:** When `status` = "Applied"

**Message:**
```
📧 New Application Received!
━━━━━━━━━━━━━━━━━━━━━━
Candidate: John Smith
Email: john@email.com
Phone: +1-555-0123
Job Position: Senior React Developer
Applied: Dec 1, 2025 9:00 AM
Skills: React, Node.js, AWS, PostgreSQL

View Full Application: [NocoDB Link]
━━━━━━━━━━━━━━━━━━━━━━
```

**Code (Pseudocode for Level 2):**
```javascript
const sendSlackNotification = async (channel, message) => {
  const webhookUrl = process.env[`SLACK_WEBHOOK_${channel}`];

  await fetch(webhookUrl, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
      text: message.text,
      blocks: message.blocks,
      attachments: message.attachments
    })
  });
};

// When new application received
app.post('/webhooks/new-application', async (req, res) => {
  const { application, candidate, job } = req.body;

  await sendSlackNotification('NEW_APPS', {
    text: `New application from ${candidate.first_name} ${candidate.last_name}`,
    blocks: [
      {
        type: 'section',
        text: {
          type: 'mrkdwn',
          text: `📧 *New Application*\n${candidate.first_name} ${candidate.last_name} applied for *${job.title}*`
        }
      },
      {
        type: 'context',
        elements: [
          { type: 'mrkdwn', text: `📧 ${candidate.email}` },
          { type: 'mrkdwn', text: `📱 ${candidate.phone || 'N/A'}` }
        ]
      }
    ]
  });

  res.json({ success: true });
});
```

#### Slack Notification 2: Interview Scheduled

**Trigger:** When `interview_scheduled` is set

**Message:**
```
📅 Interview Scheduled!
━━━━━━━━━━━━━━━━━━━━━━
Candidate: John Smith
Position: Senior React Developer
Interview Type: Technical Interview
Date: December 5, 2025
Time: 2:00 PM UTC
Location: Remote (Zoom)
Interviewer: Jane Manager

Prepare questions: [Link]
━━━━━━━━━━━━━━━━━━━━━━
```

---

## Troubleshooting

### Email Not Sending (Level 2+)

**Problem:** Emails configured but not being sent

**Debug Steps:**
1. Check SendGrid API key in `.env`
   ```bash
   # Should start with "SG."
   echo $SENDGRID_API_KEY
   ```

2. Check SendGrid logs
   - Go to SendGrid Dashboard → Activity
   - Look for failed sends
   - Check error messages

3. Verify sender email is authenticated
   - SendGrid Dashboard → Sender Authentication
   - Email should show "Verified"

4. Test with curl
   ```bash
   curl -X POST "https://api.sendgrid.com/v3/mail/send" \
     -H "Authorization: Bearer YOUR_API_KEY" \
     -H "Content-Type: application/json" \
     -d '{
       "personalizations": [{"to": [{"email": "test@example.com"}]}],
       "from": {"email": "noreply@yourcompany.com"},
       "subject": "Test",
       "content": [{"type": "text/plain", "value": "Test email"}]
     }'
   ```

### Slack Webhooks Not Working (Level 2+)

**Problem:** Slack notifications not appearing

**Debug Steps:**
1. Verify webhook URL in `.env`
   ```bash
   # Should start with "https://hooks.slack.com"
   echo $SLACK_WEBHOOK_NEW_APPS
   ```

2. Check Slack channel permissions
   - Channel should allow incoming webhooks
   - User should have permission to post

3. Test webhook with curl
   ```bash
   curl -X POST YOUR_WEBHOOK_URL \
     -H 'Content-type: application/json' \
     -d '{"text":"Test message from Terminal"}'
   ```

4. Check Slack app logs
   - Open app from Slack
   - Look at logs section
   - Check for error messages

5. Verify message format
   - Slack expects specific JSON structure
   - Test with simple text first
   - Then add blocks/formatting

### High Email Bounce Rate

**Problem:** SendGrid reporting many bounces

**Solutions:**
1. Verify email addresses are valid
   - Use email validation service
   - Remove invalid emails

2. Check sender reputation
   - SendGrid Dashboard → Reputation
   - Warm up new sending domain
   - Start with small volume

3. Implement list cleaning
   - Remove hard bounces after 2 attempts
   - Remove complaints immediately
   - Implement preference center (Level 2+)

---

## Level 3: Advanced Automation (Future)

When upgrading to Level 3, you can add:

1. **AI-Powered Candidate Matching**
   - Resume parsing
   - Skill extraction
   - Job matching algorithm

2. **Multi-Step Workflows**
   - Complex conditional logic
   - Parallel processes
   - Human approvals

3. **Advanced Notifications**
   - SMS alerts for urgent items
   - Personalized candidate emails
   - Digest summaries

4. **Data Enrichment**
   - LinkedIn profile pulls
   - Background checks
   - Skill verification

See [UPGRADE-GUIDE.md](UPGRADE-GUIDE.md) for detailed Level 3 automation roadmap.

---

## Next Steps

1. **For Level 1:** Implement formulas and rollups above
2. **For Level 2 Planning:** Create SendGrid and Slack accounts now
3. **For Level 2 Implementation:** See [API-EXPANSION-GUIDE.md](API-EXPANSION-GUIDE.md)
4. **For Level 3 Planning:** See [UPGRADE-GUIDE.md](UPGRADE-GUIDE.md)

## Additional Resources

- **SendGrid Documentation:** https://docs.sendgrid.com/
- **Slack API:** https://api.slack.com/
- **Email Template Best Practices:** https://sendgrid.com/resource/email-template-guide/
- **Slack Message Formatting:** https://api.slack.com/reference/block-kit/block-elements
