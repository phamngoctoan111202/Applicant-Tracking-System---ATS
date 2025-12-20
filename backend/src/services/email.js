import sgMail from '@sendgrid/mail';
import dotenv from 'dotenv';

dotenv.config();

// Initialize SendGrid
sgMail.setApiKey(process.env.SENDGRID_API_KEY);

const FROM_EMAIL = process.env.SENDGRID_FROM_EMAIL || 'noreply@yourcompany.com';

/**
 * Send application confirmation email to candidate
 */
export async function sendApplicationConfirmation(candidateEmail, candidateName, jobTitle) {
  const msg = {
    to: candidateEmail,
    from: FROM_EMAIL,
    subject: `Application Received - ${jobTitle}`,
    text: `Dear ${candidateName},\n\nThank you for applying to the ${jobTitle} position. We have received your application and our team will review it shortly.\n\nYou will receive updates about your application status via email.\n\nBest regards,\nRecruitment Team`,
    html: `
      <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
        <h2 style="color: #2563eb;">Application Received</h2>
        <p>Dear <strong>${candidateName}</strong>,</p>
        <p>Thank you for applying to the <strong>${jobTitle}</strong> position.</p>
        <p>We have received your application and our team will review it shortly.</p>
        <p>You will receive updates about your application status via email.</p>
        <hr style="border: 1px solid #e5e7eb; margin: 20px 0;">
        <p style="color: #6b7280; font-size: 14px;">Best regards,<br>Recruitment Team</p>
      </div>
    `
  };

  try {
    await sgMail.send(msg);
    console.log(`✓ Application confirmation email sent to ${candidateEmail}`);
    return { success: true, message: 'Email sent successfully' };
  } catch (error) {
    console.error('✗ Error sending application confirmation email:', error.message);
    throw error;
  }
}

/**
 * Send interview scheduled notification to candidate
 */
export async function sendInterviewScheduled(candidateEmail, candidateName, jobTitle, interviewDate, interviewTime, interviewLocation) {
  const msg = {
    to: candidateEmail,
    from: FROM_EMAIL,
    subject: `Interview Scheduled - ${jobTitle}`,
    text: `Dear ${candidateName},\n\nGreat news! We would like to invite you for an interview for the ${jobTitle} position.\n\nInterview Details:\nDate: ${interviewDate}\nTime: ${interviewTime}\nLocation: ${interviewLocation}\n\nPlease confirm your attendance by replying to this email.\n\nBest regards,\nRecruitment Team`,
    html: `
      <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
        <h2 style="color: #16a34a;">Interview Scheduled</h2>
        <p>Dear <strong>${candidateName}</strong>,</p>
        <p>Great news! We would like to invite you for an interview for the <strong>${jobTitle}</strong> position.</p>
        <div style="background-color: #f3f4f6; padding: 20px; border-radius: 8px; margin: 20px 0;">
          <h3 style="margin-top: 0; color: #374151;">Interview Details</h3>
          <p style="margin: 10px 0;"><strong>Date:</strong> ${interviewDate}</p>
          <p style="margin: 10px 0;"><strong>Time:</strong> ${interviewTime}</p>
          <p style="margin: 10px 0;"><strong>Location:</strong> ${interviewLocation}</p>
        </div>
        <p>Please confirm your attendance by replying to this email.</p>
        <hr style="border: 1px solid #e5e7eb; margin: 20px 0;">
        <p style="color: #6b7280; font-size: 14px;">Best regards,<br>Recruitment Team</p>
      </div>
    `
  };

  try {
    await sgMail.send(msg);
    console.log(`✓ Interview scheduled email sent to ${candidateEmail}`);
    return { success: true, message: 'Email sent successfully' };
  } catch (error) {
    console.error('✗ Error sending interview scheduled email:', error.message);
    throw error;
  }
}

/**
 * Send offer extended notification to candidate
 */
export async function sendOfferExtended(candidateEmail, candidateName, jobTitle, salary, startDate) {
  const msg = {
    to: candidateEmail,
    from: FROM_EMAIL,
    subject: `Job Offer - ${jobTitle}`,
    text: `Dear ${candidateName},\n\nCongratulations! We are pleased to extend an offer for the ${jobTitle} position.\n\nOffer Details:\nPosition: ${jobTitle}\nSalary: ${salary}\nStart Date: ${startDate}\n\nPlease review the attached offer letter and let us know your decision within 7 days.\n\nBest regards,\nRecruitment Team`,
    html: `
      <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
        <h2 style="color: #7c3aed;">Congratulations!</h2>
        <p>Dear <strong>${candidateName}</strong>,</p>
        <p>We are pleased to extend an offer for the <strong>${jobTitle}</strong> position.</p>
        <div style="background-color: #faf5ff; padding: 20px; border-radius: 8px; margin: 20px 0; border-left: 4px solid #7c3aed;">
          <h3 style="margin-top: 0; color: #374151;">Offer Details</h3>
          <p style="margin: 10px 0;"><strong>Position:</strong> ${jobTitle}</p>
          <p style="margin: 10px 0;"><strong>Salary:</strong> ${salary}</p>
          <p style="margin: 10px 0;"><strong>Start Date:</strong> ${startDate}</p>
        </div>
        <p>Please review the attached offer letter and let us know your decision within <strong>7 days</strong>.</p>
        <hr style="border: 1px solid #e5e7eb; margin: 20px 0;">
        <p style="color: #6b7280; font-size: 14px;">Best regards,<br>Recruitment Team</p>
      </div>
    `
  };

  try {
    await sgMail.send(msg);
    console.log(`✓ Offer extended email sent to ${candidateEmail}`);
    return { success: true, message: 'Email sent successfully' };
  } catch (error) {
    console.error('✗ Error sending offer extended email:', error.message);
    throw error;
  }
}

/**
 * Send status update notification to candidate
 */
export async function sendStatusUpdate(candidateEmail, candidateName, jobTitle, oldStatus, newStatus, message = '') {
  const msg = {
    to: candidateEmail,
    from: FROM_EMAIL,
    subject: `Application Status Update - ${jobTitle}`,
    text: `Dear ${candidateName},\n\nYour application status for ${jobTitle} has been updated.\n\nPrevious Status: ${oldStatus}\nNew Status: ${newStatus}\n\n${message}\n\nBest regards,\nRecruitment Team`,
    html: `
      <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
        <h2 style="color: #2563eb;">Application Status Update</h2>
        <p>Dear <strong>${candidateName}</strong>,</p>
        <p>Your application status for <strong>${jobTitle}</strong> has been updated.</p>
        <div style="background-color: #eff6ff; padding: 20px; border-radius: 8px; margin: 20px 0;">
          <p style="margin: 10px 0;"><strong>Previous Status:</strong> <span style="color: #6b7280;">${oldStatus}</span></p>
          <p style="margin: 10px 0;"><strong>New Status:</strong> <span style="color: #2563eb; font-weight: bold;">${newStatus}</span></p>
        </div>
        ${message ? `<p>${message}</p>` : ''}
        <hr style="border: 1px solid #e5e7eb; margin: 20px 0;">
        <p style="color: #6b7280; font-size: 14px;">Best regards,<br>Recruitment Team</p>
      </div>
    `
  };

  try {
    await sgMail.send(msg);
    console.log(`✓ Status update email sent to ${candidateEmail}`);
    return { success: true, message: 'Email sent successfully' };
  } catch (error) {
    console.error('✗ Error sending status update email:', error.message);
    throw error;
  }
}

/**
 * Test email configuration
 */
export async function testEmailConfig(testEmail) {
  const msg = {
    to: testEmail,
    from: FROM_EMAIL,
    subject: 'ATS Email Service Test',
    text: 'This is a test email from your ATS automation service. If you received this, SendGrid is configured correctly!',
    html: `
      <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
        <h2 style="color: #16a34a;">✓ Email Service Test</h2>
        <p>This is a test email from your <strong>ATS Automation Service</strong>.</p>
        <p>If you received this, SendGrid is configured correctly!</p>
        <hr style="border: 1px solid #e5e7eb; margin: 20px 0;">
        <p style="color: #6b7280; font-size: 14px;">ATS Automation Service</p>
      </div>
    `
  };

  try {
    await sgMail.send(msg);
    console.log(`✓ Test email sent to ${testEmail}`);
    return { success: true, message: 'Test email sent successfully' };
  } catch (error) {
    console.error('✗ Error sending test email:', error.message);
    throw error;
  }
}
