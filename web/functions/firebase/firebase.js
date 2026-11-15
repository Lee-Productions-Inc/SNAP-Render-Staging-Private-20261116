// functions/firebase/firebase.js

import { initializeApp } from "https://www.gstatic.com/firebasejs/12.3.0/firebase-app.js";
import { getAuth } from "https://www.gstatic.com/firebasejs/12.3.0/firebase-auth.js";
import { getFirestore } from "https://www.gstatic.com/firebasejs/12.3.0/firebase-firestore.js";

const firebaseConfig = {
    apiKey: "AIzaSyD2RIyb7mDFj-3JpBEJPyHgNLPV-LfoekU",
    authDomain: "snap-staging-57679.firebaseapp.com",
    projectId: "snap-staging-57679",
    storageBucket: "snap-staging-57679.firebasestorage.app",
    messagingSenderId: "392503223123",
    appId: "1:392503223123:web:3b8c3beb4daf2ba62b77a6",
};

// Initialize Firebase
const app = initializeApp(firebaseConfig);

// Firebase Authentication
const auth = getAuth(app);

// Cloud Firestore
const db = getFirestore(app);

export { app, auth, db };