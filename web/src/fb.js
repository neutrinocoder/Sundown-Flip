// Bundled Firebase pieces the game uses, exposed as window.SFFirebase
import { initializeApp } from 'firebase/app';
import { getAuth, signInAnonymously, onAuthStateChanged } from 'firebase/auth';
import { getDatabase, ref, get, set, update, remove, onValue, runTransaction, onDisconnect, push, query, orderByChild, limitToLast, goOnline, goOffline } from 'firebase/database';
window.SFFirebase = { initializeApp, getAuth, signInAnonymously, onAuthStateChanged, getDatabase, ref, get, set, update, remove, onValue, runTransaction, onDisconnect, push, query, orderByChild, limitToLast, goOnline, goOffline };
