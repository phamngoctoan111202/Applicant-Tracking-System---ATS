import express from 'express';
import { handleNocoDBWebhook } from '../controllers/webhooks.js';

const router = express.Router();

/**
 * POST /api/webhooks/nocodb
 * Receives webhook events from NocoDB
 */
router.post('/nocodb', handleNocoDBWebhook);

/**
 * GET /api/webhooks/test
 * Test endpoint to verify webhook service is running
 */
router.get('/test', (req, res) => {
  res.json({
    status: 'success',
    message: 'Webhook service is running',
    timestamp: new Date().toISOString()
  });
});

export default router;
