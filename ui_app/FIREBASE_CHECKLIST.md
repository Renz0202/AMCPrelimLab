# Firebase Setup - Visual Checklist

```
┌─────────────────────────────────────────────────────────────────┐
│                  FIREBASE SETUP PROGRESS                        │
└─────────────────────────────────────────────────────────────────┘

CURRENT STATUS:
✅ Code is ready
✅ Firebase packages installed
❌ Firebase project needs configuration

═══════════════════════════════════════════════════════════════════

OPTION A: AUTOMATIC (5 minutes) - RECOMMENDED
═══════════════════════════════════════════════════════════════════

Step 1: Install FlutterFire CLI
┌─────────────────────────────────────┐
│ dart pub global activate            │
│    flutterfire_cli                  │
└─────────────────────────────────────┘

Step 2: Navigate to Project
┌─────────────────────────────────────┐
│ cd c:\AMCGroupFive\ui_app           │
└─────────────────────────────────────┘

Step 3: Auto-configure Firebase
┌─────────────────────────────────────┐
│ flutterfire configure               │
│ (browser opens automatically        │
│  for login, then follow prompts)    │
└─────────────────────────────────────┘

✅ DONE! Skip to "Enable Services" below

═══════════════════════════════════════════════════════════════════

OPTION B: MANUAL (15-20 minutes)
═══════════════════════════════════════════════════════════════════

Step 1: Create Firebase Project
┌─────────────────────────────────────────────────────┐
│ 1. Go to: console.firebase.google.com              │
│ 2. Click "Add project"                             │
│ 3. Name: ai-persona-chat-app                       │
│ 4. Disable Analytics                               │
│ 5. Click "Create project"                          │
└─────────────────────────────────────────────────────┘

Step 2: Get Android Config
┌─────────────────────────────────────────────────────┐
│ 1. Project Settings → Add app → Android            │
│ 2. Package: com.example.ui_app (check build.gradle)│
│ 3. Download google-services.json                   │
│ 4. Move to: android/app/google-services.json       │
└─────────────────────────────────────────────────────┘

Step 3: Get iOS Config (optional)
┌─────────────────────────────────────────────────────┐
│ 1. Project Settings → Add app → iOS                │
│ 2. Bundle ID: com.amcgroup.uiApp                   │
│ 3. Download GoogleService-Info.plist               │
│ 4. Add to: ios/Runner/ (using Xcode)               │
└─────────────────────────────────────────────────────┘

Step 4: Get Web Config (optional)
┌─────────────────────────────────────────────────────┐
│ 1. Project Settings → Add app → Web                │
│ 2. Copy configuration values                       │
│ 3. Update: lib/firebase_options.dart                │
│    - apiKey: "..."                                  │
│    - appId: "..."                                   │
│    - projectId: "..."                               │
│    - etc.                                           │
└─────────────────────────────────────────────────────┘

═══════════════════════════════════════════════════════════════════

ENABLE SERVICES (Required for both options)
═══════════════════════════════════════════════════════════════════

Enable Authentication
┌─────────────────────────────────────────────────────┐
│ 1. Firebase Console → Authentication                │
│ 2. Click "Get started"                              │
│ 3. Click "Email/Password"                           │
│ 4. Toggle "Enable" → Save                           │
└─────────────────────────────────────────────────────┘

Enable Firestore Database
┌─────────────────────────────────────────────────────┐
│ 1. Firebase Console → Firestore Database            │
│ 2. Click "Create database"                          │
│ 3. Select "Start in test mode"                      │
│ 4. Choose location (e.g., us-central)               │
│ 5. Click "Enable"                                   │
└─────────────────────────────────────────────────────┘

Set Security Rules
┌─────────────────────────────────────────────────────┐
│ 1. Firestore Database → Rules tab                   │
│ 2. Paste this:                                       │
│                                                      │
│    rules_version = '2';                              │
│    service cloud.firestore {                         │
│      match /databases/{database}/documents {         │
│        match /users/{userId} {                       │
│          allow read, write: if request.auth != null  │
│             && request.auth.uid == userId;           │
│        }                                             │
│      }                                               │
│    }                                                 │
│                                                      │
│ 3. Click "Publish"                                   │
└─────────────────────────────────────────────────────┘

═══════════════════════════════════════════════════════════════════

TEST YOUR SETUP
═══════════════════════════════════════════════════════════════════

Run the App
┌─────────────────────────────────────┐
│ flutter clean                       │
│ flutter pub get                     │
│ flutter run                         │
└─────────────────────────────────────┘

Test Sign Up
┌─────────────────────────────────────────────────────┐
│ 1. Click "Sign Up" button                           │
│ 2. Fill form:                                        │
│    Name: Test User                                   │
│    Email: test@example.com                           │
│    Password: password123                             │
│ 3. Click "Create Account"                            │
│ 4. Should redirect to home                           │
└─────────────────────────────────────────────────────┘

Verify in Firebase Console
┌─────────────────────────────────────────────────────┐
│ Authentication → Users                               │
│ ✅ Should see: test@example.com                      │
│                                                      │
│ Firestore Database → Data                            │
│ ✅ Should see: users collection with test user       │
└─────────────────────────────────────────────────────┘

Test Chat History
┌─────────────────────────────────────────────────────┐
│ 1. Select a persona (e.g., Rizal History)           │
│ 2. Send message: "Hello"                             │
│ 3. Close and reopen app                              │
│ 4. Open same persona                                 │
│ ✅ Chat history should be there!                     │
└─────────────────────────────────────────────────────┘

═══════════════════════════════════════════════════════════════════

FILES CHECKLIST
═══════════════════════════════════════════════════════════════════

After setup, verify these files exist:

✅ Already there:
   lib/main.dart
   lib/auth_provider.dart
   lib/services/chat_history_service.dart
   lib/screens/login_screen.dart
   lib/screens/signup_screen.dart
   pubspec.yaml (with Firebase packages)

❌ You need to add/update:
   lib/firebase_options.dart           (update with your values)
   android/app/google-services.json    (download from Firebase)
   ios/Runner/GoogleService-Info.plist (download from Firebase)

═══════════════════════════════════════════════════════════════════

QUICK REFERENCE
═══════════════════════════════════════════════════════════════════

Firebase Console:    https://console.firebase.google.com/
Detailed Guide:      See FIREBASE_STEP_BY_STEP.md
Quick Start:         See FIREBASE_QUICK_START.md
Full Documentation:  See FIREBASE_SETUP.md

═══════════════════════════════════════════════════════════════════

TROUBLESHOOTING
═══════════════════════════════════════════════════════════════════

Problem: "No Firebase App has been created"
→ Run: flutterfire configure
→ Or update firebase_options.dart manually

Problem: "Email/Password sign in is disabled"
→ Enable in Firebase Console → Authentication

Problem: Build fails
→ Run: flutter clean && flutter pub get

Problem: Data not saving
→ Check user is logged in (not guest mode)
→ Check Firestore security rules

═══════════════════════════════════════════════════════════════════

HELP & SUPPORT
═══════════════════════════════════════════════════════════════════

Read detailed guide: FIREBASE_STEP_BY_STEP.md
Everything explained step-by-step with screenshots references!

═══════════════════════════════════════════════════════════════════
```

## Quick Command Reference

```bash
# Automatic setup (recommended)
dart pub global activate flutterfire_cli
firebase login
cd c:\AMCGroupFive\ui_app
flutterfire configure

# Build and run
flutter clean
flutter pub get
flutter run

# Check status
flutter doctor
flutter devices
```

## Success Indicators

✅ App builds without errors
✅ Can create new account
✅ User appears in Firebase Console → Authentication
✅ Can login with credentials
✅ Chat messages persist after app restart
✅ Data visible in Firestore Console

---

**Ready to start?** Open `FIREBASE_STEP_BY_STEP.md` for full instructions!
