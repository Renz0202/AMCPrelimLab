# Firebase Database Setup - Complete Step-by-Step Guide

## Prerequisites Checklist

Before starting, ensure you have:
- [ ] Flutter installed (`flutter --version` in terminal)
- [ ] Google account (for Firebase Console)
- [ ] Internet connection
- [ ] Code editor (VS Code recommended)

---

## 🎯 METHOD 1: AUTOMATIC SETUP (Recommended - Easiest)

This method automatically configures everything for you.

### Step 1: Install FlutterFire CLI

Open your terminal and run:

```bash
dart pub global activate flutterfire_cli
```

**Expected output:**
```
Resolving dependencies...
+ flutterfire_cli 0.x.x
Successfully activated flutterfire_cli!
```

### Step 2: Login to Firebase (Handled Automatically)

**Note:** You don't need to run `firebase login` separately. The next step (`flutterfire configure`) will automatically open your browser for authentication when needed.

### Step 3: Navigate to Your Project

```bash
cd c:\AMCGroupFive\ui_app
```

### Step 4: Configure Firebase Automatically

```bash
flutterfire configure
```

**What happens:**
1. **Select or Create Project:**
   ```
   ? Select a Firebase project to configure your Flutter application with
   > <create a new project>
     my-existing-project-1
     my-existing-project-2
   ```
   - Use arrow keys to navigate
   - Press Enter to select
   - If creating new: enter project name (e.g., `ai-persona-chat`)

2. **Select Platforms:**
   ```
   ? Which platforms should your configuration support?
   > android
     ios
     macos
     web
   ```
   - Press Space to select platforms you need
   - Press Enter to continue

3. **Processing:**
   ```
   i Firebase project ai-persona-chat selected.
   ✔ Downloading configuration files...
   ✔ Updating lib/firebase_options.dart
   ✔ Downloading android/app/google-services.json
   ✔ Firebase configuration file lib/firebase_options.dart generated successfully
   ```

**✅ DONE! Skip to Step 5 (Enable Services)**

---

## 🎯 METHOD 2: MANUAL SETUP (Detailed)

Use this if automatic setup doesn't work.

### Step 1: Create Firebase Project

1. **Open Firebase Console:**
   - Go to: https://console.firebase.google.com/
   - Click **"Get started"** or **"Go to console"**

2. **Create New Project:**
   - Click **"Add project"** (or **"Create a project"**)
   
   ![Create Project Button]

3. **Enter Project Details:**
   - **Step 1/3:** Enter project name
     ```
     Project name: ai-persona-chat-app
     ```
     (Note: Firebase will suggest a unique project ID like `ai-persona-chat-app-abc123`)
   - Click **"Continue"**

4. **Google Analytics (Optional):**
   - **Step 2/3:** Toggle OFF "Enable Google Analytics"
     (Not needed for this project)
   - Click **"Continue"**

5. **Finalize:**
   - **Step 3/3:** Review and click **"Create project"**
   - Wait 30-60 seconds for project creation
   - Click **"Continue"** when ready

**✅ Project Created!**

---

### Step 2: Enable Authentication

1. **Navigate to Authentication:**
   - In Firebase Console left sidebar
   - Click **"Authentication"**
   - Click **"Get started"** button

2. **Enable Email/Password:**
   - Click **"Sign-in method"** tab (top of page)
   - Find **"Email/Password"** in the providers list
   - Click on it
   - Toggle **"Enable"** switch to ON
   - Click **"Save"**

**✅ Authentication Enabled!**

---

### Step 3: Enable Firestore Database

1. **Navigate to Firestore:**
   - In Firebase Console left sidebar
   - Click **"Firestore Database"**
   - Click **"Create database"** button

2. **Select Mode:**
   - Choose **"Start in test mode"** (for development)
     ```
     Your data will be public for 30 days
     ```
   - Click **"Next"**

   > **For Production:** Use "Start in production mode" and set security rules later

3. **Choose Location:**
   - Select closest location (e.g., `us-central`, `asia-southeast1`)
   - Click **"Enable"**
   - Wait 1-2 minutes for database creation

4. **Verify:**
   - You should see empty database with "Start collection" button
   - Database is ready!

**✅ Firestore Database Created!**

---

### Step 4: Configure Android App

1. **Add Android App:**
   - In Firebase Console, click gear icon (⚙️) next to "Project Overview"
   - Click **"Project settings"**
   - Scroll down to "Your apps" section
   - Click **Android icon** (robot icon)

2. **Get Android Package Name:**
   - Open file: `c:\AMCGroupFive\ui_app\android\app\build.gradle`
   - Find line:
     ```gradle
     applicationId "com.example.ui_app"  // Or similar
     ```
   - Copy this package name

3. **Register App:**
   - Paste package name into "Android package name" field
     ```
     Android package name: com.example.ui_app
     ```
   - App nickname (optional): `UI App`
   - Click **"Register app"**

4. **Download Config File:**
   - Click **"Download google-services.json"**
   - Save the file

5. **Add Config File to Project:**
   - Move downloaded file to:
     ```
     c:\AMCGroupFive\ui_app\android\app\google-services.json
     ```
   
   **Using File Explorer:**
   ```
   Downloads\google-services.json
       ↓
   Copy to:
       ↓
   c:\AMCGroupFive\ui_app\android\app\google-services.json
   ```

6. **Verify Android Configuration:**
   - Open `android\build.gradle`
   - Check this line exists in `dependencies`:
     ```gradle
     classpath 'com.google.gms:google-services:4.3.15'
     ```
   
   - Open `android\app\build.gradle`
   - Check this line exists at the bottom:
     ```gradle
     apply plugin: 'com.google.android.gms.google-services'
     ```

**✅ Android Configured!**

---

### Step 5: Configure iOS App (If needed)

1. **Add iOS App:**
   - In Firebase Project Settings
   - Click **iOS icon** (Apple icon)

2. **Get iOS Bundle ID:**
   - Default is: `com.amcgroup.uiApp`
   - Or open Xcode and check

3. **Register App:**
   - Enter Bundle ID: `com.amcgroup.uiApp`
   - Click **"Register app"**

4. **Download Config File:**
   - Click **"Download GoogleService-Info.plist"**
   - Save the file

5. **Add Config File (Using Xcode):**
   - Open Xcode: `ios\Runner.xcworkspace`
   - Drag `GoogleService-Info.plist` into `Runner` folder in Xcode
   - Check "Copy items if needed"
   - Check "Runner" target
   - Click "Finish"

**✅ iOS Configured!**

---

### Step 6: Configure Web App (If needed)

1. **Add Web App:**
   - In Firebase Project Settings
   - Click **Web icon** (`</>`)

2. **Register App:**
   - App nickname: `UI App Web`
   - Click **"Register app"**

3. **Copy Configuration:**
   - You'll see something like:
     ```javascript
     const firebaseConfig = {
       apiKey: "AIzaSyABC123...",
       authDomain: "ai-persona-chat-app.firebaseapp.com",
       projectId: "ai-persona-chat-app",
       storageBucket: "ai-persona-chat-app.appspot.com",
       messagingSenderId: "123456789",
       appId: "1:123456789:web:abc123..."
     };
     ```
   - Copy these values

4. **Update Flutter Config File:**
   - Open `c:\AMCGroupFive\ui_app\lib\firebase_options.dart`
   - Replace the `web` section:
     ```dart
     static const FirebaseOptions web = FirebaseOptions(
       apiKey: 'AIzaSyABC123...',              // From Firebase Console
       appId: '1:123456789:web:abc123...',     // From Firebase Console
       messagingSenderId: '123456789',         // From Firebase Console
       projectId: 'ai-persona-chat-app',       // From Firebase Console
       authDomain: 'ai-persona-chat-app.firebaseapp.com',
       storageBucket: 'ai-persona-chat-app.appspot.com',
     );
     ```

5. **Update Android Section:**
   - Open the `google-services.json` file you downloaded
   - Find these values and update `firebase_options.dart`:
     ```dart
     static const FirebaseOptions android = FirebaseOptions(
       apiKey: 'YOUR_ANDROID_API_KEY',         // From google-services.json -> "api_key" -> "current_key"
       appId: 'YOUR_ANDROID_APP_ID',           // From google-services.json -> "client" -> "mobilesdk_app_id"
       messagingSenderId: 'YOUR_SENDER_ID',    // From google-services.json -> "project_number"
       projectId: 'ai-persona-chat-app',       // From google-services.json -> "project_id"
       storageBucket: 'ai-persona-chat-app.appspot.com',
     );
     ```

**✅ Web Configured!**

---

## Step 5: Set Up Firestore Security Rules

1. **Navigate to Firestore Rules:**
   - In Firebase Console
   - Click **"Firestore Database"**
   - Click **"Rules"** tab

2. **Replace Default Rules:**
   - Delete existing rules
   - Paste this:
     ```javascript
     rules_version = '2';
     service cloud.firestore {
       match /databases/{database}/documents {
         // Allow users to read and write only their own data
         match /users/{userId} {
           allow read, write: if request.auth != null && request.auth.uid == userId;
         }
       }
     }
     ```

3. **Publish Rules:**
   - Click **"Publish"** button
   - Wait for confirmation

**✅ Security Rules Set!**

---

## Step 6: Test Your Setup

### Test 1: Check Flutter Dependencies

```bash
cd c:\AMCGroupFive\ui_app
flutter pub get
```

**Expected output:**
```
Running "flutter pub get" in ui_app...
Got dependencies!
```

### Test 2: Run the App

```bash
flutter run
```

**Or for specific platform:**
```bash
flutter run -d chrome        # Web
flutter run -d windows       # Windows
flutter run -d <device-id>   # Android/iOS device
```

### Test 3: Test Authentication

1. **Launch App**
2. **Click "Sign Up" button**
3. **Fill in form:**
   - Name: `Test User`
   - Email: `test@example.com`
   - Password: `password123`
   - Confirm password: `password123`
   - Check "I agree to Terms & Conditions"
4. **Click "Create Account"**

**Expected:**
- Account created successfully
- Redirected to home screen
- No error messages

### Test 4: Verify in Firebase Console

1. **Check Authentication:**
   - Go to Firebase Console → Authentication → Users
   - You should see: `test@example.com` in the users list
   - Status: Enabled

2. **Check Firestore:**
   - Go to Firebase Console → Firestore Database → Data
   - You should see:
     ```
     users (collection)
       └── <auto-generated-id> (document)
           ├── email: "test@example.com"
           ├── name: "Test User"
           └── createdAt: <timestamp>
     ```

**✅ Authentication Working!**

### Test 5: Test Chat History

1. **In the app:**
   - Select a persona (e.g., "Rizal History Expert")
   - Send a message: "Hello"
   - Wait for AI response

2. **Close and Reopen App**
   - Select same persona
   - Your chat history should be there!

3. **Check Firestore:**
   - Go to Firebase Console → Firestore Database
   - Open the user document
   - You should see:
     ```
     users/<user-id>/
       ├── email: "test@example.com"
       ├── name: "Test User"
       ├── chatHistory: {
       │     rizal_history: [
       │       { role: "user", text: "Hello" },
       │       { role: "assistant", text: "..." }
       │     ]
       │   }
       └── lastUpdated: <timestamp>
     ```

**✅ Chat History Working!**

---

## 📁 Final File Structure

After setup, you should have:

```
ui_app/
├── android/
│   └── app/
│       └── google-services.json          ✅ (Android config)
├── ios/
│   └── Runner/
│       └── GoogleService-Info.plist      ✅ (iOS config)
├── lib/
│   ├── firebase_options.dart             ✅ (Updated with your values)
│   ├── auth_provider.dart                ✅ (Already there)
│   ├── services/
│   │   └── chat_history_service.dart     ✅ (Already there)
│   └── main.dart                         ✅ (Already there)
└── pubspec.yaml                          ✅ (Already has Firebase packages)
```

---

## 🔍 Troubleshooting

### Error: "No Firebase App has been created"

**Problem:** `firebase_options.dart` not configured properly

**Solution:**
1. Run `flutterfire configure` again
2. Or manually update `firebase_options.dart` with correct values
3. Make sure Firebase is initialized in `main.dart` (already done)

### Error: "Please add google-services.json"

**Problem:** Missing Android config file

**Solution:**
1. Download from Firebase Console → Project Settings → Android app
2. Place in `android/app/google-services.json`
3. Run `flutter clean && flutter pub get`

### Error: "Email/Password sign in is disabled"

**Problem:** Email auth not enabled in Firebase

**Solution:**
1. Firebase Console → Authentication → Sign-in method
2. Enable Email/Password provider
3. Click Save

### Error: "Insufficient permissions" when saving chat

**Problem:** Firestore security rules too restrictive

**Solution:**
1. Firebase Console → Firestore → Rules
2. Update rules (see Step 5 above)
3. Click Publish

### Error: Build fails on Android

**Solution:**
```bash
flutter clean
flutter pub get
cd android
./gradlew clean
cd ..
flutter run
```

### Can't see data in Firestore

**Checklist:**
- [ ] User is logged in (not in guest mode)
- [ ] Firestore is enabled in Firebase Console
- [ ] Security rules are set correctly
- [ ] Internet connection is working
- [ ] Check console for error messages

---

## 🎉 Success Checklist

You're done when you can check all these:

- [ ] Firebase project created
- [ ] Authentication enabled (Email/Password)
- [ ] Firestore database created
- [ ] Config files added (`google-services.json` and/or `GoogleService-Info.plist`)
- [ ] `firebase_options.dart` updated
- [ ] Security rules published
- [ ] App builds without errors
- [ ] Can create new account
- [ ] New user appears in Firebase Console → Authentication
- [ ] Can login with created account
- [ ] Chat messages save and persist
- [ ] Chat history appears in Firestore Database

---

## 📞 Need Help?

### Useful Links:
- Firebase Console: https://console.firebase.google.com/
- Firebase Documentation: https://firebase.google.com/docs
- FlutterFire Documentation: https://firebase.flutter.dev/
- Flutter Documentation: https://docs.flutter.dev/

### Common Commands:
```bash
# Check Flutter installation
flutter doctor

# Get dependencies
flutter pub get

# Clean build
flutter clean

# Run app
flutter run

# Run on specific device
flutter devices
flutter run -d <device-id>

# Configure Firebase
flutterfire configure
```

---

## 🎯 Next Steps After Setup

1. **Test all features:**
   - Sign up new user
   - Login/logout
   - Send chat messages
   - Verify persistence

2. **Deploy to production:**
   - Update Firestore rules for production
   - Enable app verification
   - Set up proper error handling

3. **Optional enhancements:**
   - Add password reset
   - Add Google Sign-In
   - Add profile pictures
   - Enable real-time sync

---

**Last updated:** February 10, 2026
**Your app version:** 1.0.0

Good luck! 🚀
