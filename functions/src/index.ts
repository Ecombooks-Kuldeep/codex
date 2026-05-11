import admin from 'firebase-admin';
import {onRequest} from 'firebase-functions/v2/https';
import {createApi} from './api/routes';

admin.initializeApp();
export const api = onRequest({cors: true, region: 'us-central1', maxInstances: 10}, createApi());
