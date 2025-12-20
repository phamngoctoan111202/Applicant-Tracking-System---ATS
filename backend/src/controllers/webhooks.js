import {
  sendApplicationConfirmation,
  sendInterviewScheduled,
  sendOfferExtended,
  sendStatusUpdate
} from '../services/email.js';

import {
  notifyNewApplication,
  notifyStatusChange,
  notifyInterviewScheduled,
  notifyOfferExtended,
  notifyHired
} from '../services/slack.js';

/**
 * Handle NocoDB webhook events
 * This function processes webhooks from NocoDB when records are created or updated
 */
export async function handleNocoDBWebhook(req, res) {
  try {
    const webhookData = req.body;

    console.log('===========================================');
    console.log('📨 Webhook received from NocoDB');
    console.log('===========================================');
    console.log('Type:', webhookData.type);
    console.log('Data:', JSON.stringify(webhookData.data, null, 2));
    console.log('===========================================');

    // Validate webhook data
    if (!webhookData.type || !webhookData.data) {
      console.error('✗ Invalid webhook data structure');
      return res.status(400).json({
        error: 'Invalid webhook data',
        message: 'Missing type or data fields'
      });
    }

    const { type, data } = webhookData;
    const operation = type; // e.g., 'records.after.insert', 'records.after.update'

    // Process different webhook events
    // Handle both "Applications" table and "candidates" table
    if (operation.includes('Applications') || operation.includes('insert') || operation.includes('update')) {
      await handleApplicationEvent(operation, data);
    } else if (operation.includes('Interviews')) {
      await handleInterviewEvent(operation, data);
    } else {
      console.log(`ℹ️  Unhandled webhook type: ${operation}`);
    }

    // Send success response to NocoDB
    res.status(200).json({
      success: true,
      message: 'Webhook processed successfully',
      timestamp: new Date().toISOString()
    });

  } catch (error) {
    console.error('✗ Error processing webhook:', error);
    res.status(500).json({
      error: 'Webhook processing failed',
      message: error.message
    });
  }
}

/**
 * Handle Application table events
 */
async function handleApplicationEvent(operation, data) {
  try {
    // Extract application data (handle both applications and candidates table)
    // NocoDB sends data in format: { rows: [...] } or just the record
    const records = data.rows || (Array.isArray(data) ? data : [data]);
    const record = records[0]; // Get first record

    const candidateEmail = record.email || record.candidate_email;
    const candidateName = `${record.first_name || ''} ${record.last_name || ''}`.trim() || record.candidate_name || record.name;
    const jobTitle = record.job_title || 'our open position';
    const status = record.status;
    const resumeUrl = record.resume_attachment || record.resume_url;
    const phone = record.phone;

    if (!candidateEmail || !candidateName) {
      console.warn('⚠️  Missing candidate email or name, skipping notifications');
      return;
    }

    // Handle INSERT - New Application
    if (operation.includes('insert') || operation.includes('after.insert')) {
      console.log(`📝 Processing new application: ${candidateName} → ${jobTitle}`);

      // Send confirmation email to candidate
      try {
        await sendApplicationConfirmation(candidateEmail, candidateName, jobTitle);
      } catch (error) {
        console.error('Failed to send application confirmation email:', error.message);
      }

      // Send Slack notification to team
      try {
        await notifyNewApplication(candidateName, jobTitle, candidateEmail, phone, resumeUrl);
      } catch (error) {
        console.error('Failed to send Slack notification:', error.message);
      }
    }

    // Handle UPDATE - Status Change
    if (operation.includes('update') || operation.includes('after.update')) {
      console.log(`🔄 Processing status update: ${candidateName} → ${status}`);

      const oldStatus = record.old_status || 'Previous Status';
      const newStatus = status;

      // Send different emails based on new status
      if (newStatus === 'Interview Scheduled') {
        try {
          const interviewDate = record.interview_date || 'TBD';
          const interviewTime = record.interview_time || 'TBD';
          const interviewLocation = record.interview_location || 'Office / Video Call';

          await sendInterviewScheduled(
            candidateEmail,
            candidateName,
            jobTitle,
            interviewDate,
            interviewTime,
            interviewLocation
          );

          await notifyInterviewScheduled(
            candidateName,
            jobTitle,
            interviewDate,
            interviewTime,
            record.interviewer || 'TBD'
          );
        } catch (error) {
          console.error('Failed to send interview scheduled notifications:', error.message);
        }
      } else if (newStatus === 'Offer Extended') {
        try {
          const salary = record.offered_salary || 'Competitive';
          const startDate = record.start_date || 'TBD';

          await sendOfferExtended(
            candidateEmail,
            candidateName,
            jobTitle,
            salary,
            startDate
          );

          await notifyOfferExtended(
            candidateName,
            jobTitle,
            salary,
            startDate
          );
        } catch (error) {
          console.error('Failed to send offer extended notifications:', error.message);
        }
      } else if (newStatus === 'Hired') {
        try {
          const startDate = record.start_date || 'TBD';

          await notifyHired(candidateName, jobTitle, startDate);

          // Send welcome email to new hire
          await sendStatusUpdate(
            candidateEmail,
            candidateName,
            jobTitle,
            oldStatus,
            newStatus,
            `Welcome to the team! We're excited to have you join us. You'll receive onboarding information shortly.`
          );
        } catch (error) {
          console.error('Failed to send hired notifications:', error.message);
        }
      } else if (newStatus === 'Rejected') {
        try {
          await sendStatusUpdate(
            candidateEmail,
            candidateName,
            jobTitle,
            oldStatus,
            newStatus,
            `Thank you for your interest in our company. While we've decided to move forward with other candidates for this position, we encourage you to apply for future openings that match your skills.`
          );
        } catch (error) {
          console.error('Failed to send rejection email:', error.message);
        }
      } else {
        // Generic status update
        try {
          await sendStatusUpdate(candidateEmail, candidateName, jobTitle, oldStatus, newStatus);
          await notifyStatusChange(candidateName, jobTitle, oldStatus, newStatus);
        } catch (error) {
          console.error('Failed to send status update notifications:', error.message);
        }
      }
    }

    console.log('✓ Application event processed successfully');
  } catch (error) {
    console.error('✗ Error handling application event:', error);
    throw error;
  }
}

/**
 * Handle Interview table events
 */
async function handleInterviewEvent(operation, data) {
  try {
    console.log(`📅 Processing interview event: ${operation}`);

    const interview = data;
    const candidateEmail = interview.candidate_email;
    const candidateName = interview.candidate_name;
    const jobTitle = interview.job_title || 'Position';
    const interviewDate = interview.interview_date;
    const interviewTime = interview.interview_time;
    const interviewLocation = interview.location || 'Office / Video Call';
    const interviewer = interview.interviewer;

    if (!candidateEmail || !candidateName) {
      console.warn('⚠️  Missing candidate email or name, skipping notifications');
      return;
    }

    // Handle new interview scheduled
    if (operation.includes('insert') || operation.includes('after.insert')) {
      try {
        await sendInterviewScheduled(
          candidateEmail,
          candidateName,
          jobTitle,
          interviewDate,
          interviewTime,
          interviewLocation
        );

        await notifyInterviewScheduled(
          candidateName,
          jobTitle,
          interviewDate,
          interviewTime,
          interviewer
        );
      } catch (error) {
        console.error('Failed to send interview scheduled notifications:', error.message);
      }
    }

    console.log('✓ Interview event processed successfully');
  } catch (error) {
    console.error('✗ Error handling interview event:', error);
    throw error;
  }
}
