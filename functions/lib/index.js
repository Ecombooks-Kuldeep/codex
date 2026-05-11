"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.api = void 0;
const firebase_admin_1 = __importDefault(require("firebase-admin"));
const https_1 = require("firebase-functions/v2/https");
const routes_1 = require("./api/routes");
firebase_admin_1.default.initializeApp();
exports.api = (0, https_1.onRequest)({ cors: true, region: 'us-central1', maxInstances: 10 }, (0, routes_1.createApi)());
