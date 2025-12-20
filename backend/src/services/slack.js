import axios from 'axios';
import dotenv from 'dotenv';

dotenv.config();

const SLACK_WEBHOOK_URL = process.env.SLACK_WEBHOOK_URL;

/**
 * Send notification to Slack channel
 */
async function sendSlackNotification(payload) {
  if (!SLACK_WEBHOOK_URL || SLACK_WEBHOOK_URL.includes('YOUR/WEBHOOK/URL')) {
    console.warn('⚠️  Slack webhook URL not configured. Skipping Slack notification.');
    return { success: false, message: 'Slack webhook not configured' };
  }

  try {
    await axios.post(SLACK_WEBHOOK_URL, payload);
    console.log('✓ Slack notification sent successfully');
    return { success: true, message: 'Slack notification sent' };
  } catch (error) {
    console.error('✗ Error sending Slack notification:', error.message);
    throw error;
  }
}

/**
 * Notify about new application
 */
export async function notifyNewApplication(candidateName, jobTitle, email, phone, resumeUrl) {
  const payload = {
    blocks: [
      {
        type: 'header',
        text: {
          type: 'plain_text',
          text: '📝 New Application Received',
          emoji: true
        }
      },
      {
        type: 'section',
        fields: [
          {
            type: 'mrkdwn',
            text: `*Candidate:*\n${candidateName}`
          },
          {
            type: 'mrkdwn',
            text: `*Position:*\n${jobTitle}`
          },
          {
            type: 'mrkdwn',
            text: `*Email:*\n${email}`
          },
          {
            type: 'mrkdwn',
            text: `*Phone:*\n${phone || 'N/A'}`
          }
        ]
      },
      {
        type: 'section',
        text: {
          type: 'mrkdwn',
          text: resumeUrl ? `*Resume:* <${resumeUrl}|View Resume>` : '*Resume:* Not provided'
        }
      },
      {
        type: 'context',
        elements: [
          {
            type: 'mrkdwn',
            text: `⏰ ${new Date().toLocaleString('en-US', { timeZone: 'UTC', dateStyle: 'medium', timeStyle: 'short' })} UTC`
          }
        ]
      }
    ]
  };

  return await sendSlackNotification(payload);
}

/**
 * Notify about application status change
 */
export async function notifyStatusChange(candidateName, jobTitle, oldStatus, newStatus, updatedBy = 'System') {
  const statusEmoji = {
    'New Application': '📝',
    'CV Reviewed': '👀',
    'Interview Scheduled': '📅',
    'Interviewed': '💬',
    'Offer Extended': '🎉',
    'Hired': '✅',
    'Rejected': '❌',
    'Withdrawn': '🚫'
  };

  const payload = {
    blocks: [
      {
        type: 'header',
        text: {
          type: 'plain_text',
          text: `${statusEmoji[newStatus] || '🔄'} Application Status Updated`,
          emoji: true
        }
      },
      {
        type: 'section',
        fields: [
          {
            type: 'mrkdwn',
            text: `*Candidate:*\n${candidateName}`
          },
          {
            type: 'mrkdwn',
            text: `*Position:*\n${jobTitle}`
          },
          {
            type: 'mrkdwn',
            text: `*Previous Status:*\n${oldStatus}`
          },
          {
            type: 'mrkdwn',
            text: `*New Status:*\n*${newStatus}*`
          }
        ]
      },
      {
        type: 'context',
        elements: [
          {
            type: 'mrkdwn',
            text: `Updated by: ${updatedBy} | ${new Date().toLocaleString('en-US', { timeZone: 'UTC', dateStyle: 'medium', timeStyle: 'short' })} UTC`
          }
        ]
      }
    ]
  };

  return await sendSlackNotification(payload);
}

/**
 * Notify about interview scheduled
 */
export async function notifyInterviewScheduled(candidateName, jobTitle, interviewDate, interviewTime, interviewer) {
  const payload = {
    blocks: [
      {
        type: 'header',
        text: {
          type: 'plain_text',
          text: '📅 Interview Scheduled',
          emoji: true
        }
      },
      {
        type: 'section',
        fields: [
          {
            type: 'mrkdwn',
            text: `*Candidate:*\n${candidateName}`
          },
          {
            type: 'mrkdwn',
            text: `*Position:*\n${jobTitle}`
          },
          {
            type: 'mrkdwn',
            text: `*Date:*\n${interviewDate}`
          },
          {
            type: 'mrkdwn',
            text: `*Time:*\n${interviewTime}`
          }
        ]
      },
      {
        type: 'section',
        text: {
          type: 'mrkdwn',
          text: `*Interviewer:* ${interviewer || 'TBD'}`
        }
      },
      {
        type: 'context',
        elements: [
          {
            type: 'mrkdwn',
            text: `⏰ ${new Date().toLocaleString('en-US', { timeZone: 'UTC', dateStyle: 'medium', timeStyle: 'short' })} UTC`
          }
        ]
      }
    ]
  };

  return await sendSlackNotification(payload);
}

/**
 * Notify about offer extended
 */
export async function notifyOfferExtended(candidateName, jobTitle, salary, startDate) {
  const payload = {
    blocks: [
      {
        type: 'header',
        text: {
          type: 'plain_text',
          text: '🎉 Offer Extended',
          emoji: true
        }
      },
      {
        type: 'section',
        fields: [
          {
            type: 'mrkdwn',
            text: `*Candidate:*\n${candidateName}`
          },
          {
            type: 'mrkdwn',
            text: `*Position:*\n${jobTitle}`
          },
          {
            type: 'mrkdwn',
            text: `*Salary:*\n${salary}`
          },
          {
            type: 'mrkdwn',
            text: `*Start Date:*\n${startDate}`
          }
        ]
      },
      {
        type: 'context',
        elements: [
          {
            type: 'mrkdwn',
            text: `⏰ ${new Date().toLocaleString('en-US', { timeZone: 'UTC', dateStyle: 'medium', timeStyle: 'short' })} UTC`
          }
        ]
      }
    ]
  };

  return await sendSlackNotification(payload);
}

/**
 * Notify about candidate hired
 */
export async function notifyHired(candidateName, jobTitle, startDate) {
  const payload = {
    blocks: [
      {
        type: 'header',
        text: {
          type: 'plain_text',
          text: '✅ New Hire!',
          emoji: true
        }
      },
      {
        type: 'section',
        text: {
          type: 'mrkdwn',
          text: `*${candidateName}* has been hired for the *${jobTitle}* position! 🎊`
        }
      },
      {
        type: 'section',
        fields: [
          {
            type: 'mrkdwn',
            text: `*Start Date:*\n${startDate}`
          }
        ]
      },
      {
        type: 'context',
        elements: [
          {
            type: 'mrkdwn',
            text: `⏰ ${new Date().toLocaleString('en-US', { timeZone: 'UTC', dateStyle: 'medium', timeStyle: 'short' })} UTC`
          }
        ]
      }
    ]
  };

  return await sendSlackNotification(payload);
}

/**
 * Test Slack webhook configuration
 */
export async function testSlackWebhook() {
  const payload = {
    blocks: [
      {
        type: 'header',
        text: {
          type: 'plain_text',
          text: '✓ Slack Integration Test',
          emoji: true
        }
      },
      {
        type: 'section',
        text: {
          type: 'mrkdwn',
          text: 'This is a test notification from your *ATS Automation Service*.\n\nIf you received this, Slack integration is configured correctly! 🎉'
        }
      },
      {
        type: 'context',
        elements: [
          {
            type: 'mrkdwn',
            text: `⏰ ${new Date().toLocaleString('en-US', { timeZone: 'UTC', dateStyle: 'medium', timeStyle: 'short' })} UTC`
          }
        ]
      }
    ]
  };

  return await sendSlackNotification(payload);
}
