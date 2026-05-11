declare module 'express' {
  const express: any;
  export default express;
}

declare module 'zod' {
  export const z: any;
}

declare module 'firebase-admin/firestore' {
  export function getFirestore(): any;
}

declare module 'firebase-admin' {
  const admin: { initializeApp(): void };
  export default admin;
}

declare module 'firebase-functions/v2/https' {
  export function onRequest(options: any, handler: any): any;
}
