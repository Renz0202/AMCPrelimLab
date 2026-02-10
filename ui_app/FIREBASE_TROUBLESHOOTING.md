# Firebase Connection Troubleshooting Guide

## Common Issues and Solutions

### 1. "No Firebase App has been created" Error

**Symptoms:**
```
[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] 
Unhandled Exception: [core/no-app] No Firebase App '[DEFAULT]' has been created
```

**Causes:**
- Firebase not initialized in main.dart
- firebase_options.dart has placeholder values
- Wrong platform configuration

**Solutions:**

**Option A: Use FlutterFire CLI (Recommended)**
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

**Option B: Manual Fix**
1. Verify `lib/firebase_options.dart` has real values (not "YOUR_API_KEY")
2. Check `lib/main.dart` has:
   ```dart
   void main() async {
     WidgetsFlutterBinding.ensureInitialized();
     await Firebase.initializeApp(
       options: DefaultFirebaseOptions.currentPlatform,
     );
     runApp(MyApp());
   }
   ```
3. Run `flutter clean && flutter pub get`

---

### 2. "google-services.json is missing" (Android)

**Symptoms:**
```
* What went wrong:
Execution failed for task ':app:processDebugGoogleServices'.
> File google-services.json is missing.
```

**Solution:**
1. Go to Firebase Console → Project Settings
2. Scroll to "Your apps" → Android app
3. Click "Download google-services.json"
4. Place file at: `android/app/google-services.json`
5. Verify path is exactly: `ui_app/android/app/google-services.json`
6. Run:
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

**File structure should be:**
```
android/
  └── app/
      ├── build.gradle
      └── google-services.json  ← Here!
```

---

### 3. "Email/Password sign in is disabled"

**Symptoms:**
- Sign up button doesn't work
- Error: "This operation is not allowed"
- Console shows: `ERROR_OPERATION_NOT_ALLOWED`

**Solution:**
1. Go to Firebase Console
2. Click **Authentication**
3. Click **Sign-in method** tab
4. Find **Email/Password** provider
5. Click on it
6. Toggle **Enable** switch to ON
7. Click **Save**
8. Try signing up again

---

### 4. "Permission denied" when saving chat history

**Symptoms:**
```
Error saving chat history: [cloud_firestore/permission-denied] 
The caller does not have permission
```

**Causes:**
- Firestore security rules too restrictive
- User not authenticated
- Wrong user ID in request

**Solutions:**

**Fix 1: Update Security Rules**
1. Firebase Console → Firestore Database
2. Click **Rules** tab
3. Replace with:
   ```javascript
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /users/{userId} {
         allow read, write: if request.auth != null 
                           && request.auth.uid == userId;
       }
     }
   }
   ```
4. Click **Publish**

**Fix 2: Verify User is Logged In**
- Check user isn't in "Guest" mode
- Verify `AuthProvider.isLoggedIn` is true
- Try logging out and back in

---

### 5. Build fails on Android

**Symptoms:**
```
FAILURE: Build failed with an exception.
* What went wrong:
Could not resolve all files for configuration ':app:debugCompileClasspath'.
```

**Solution:**
```bash
# Clean everything
flutter clean
cd android
gradlew clean
cd ..

# Get dependencies
flutter pub get

# Try building again
flutter run
```

**If still fails:**
1. Check `android/build.gradle` has:
   ```gradle
   dependencies {
       classpath 'com.android.tools.build:gradle:7.3.0'
       classpath 'com.google.gms:google-services:4.3.15'
   }
   ```

2. Check `android/app/build.gradle` has at bottom:
   ```gradle
   apply plugin: 'com.google.android.gms.google-services'
   ```

3. Check `android/gradle.properties` has:
   ```properties
   android.useAndroidX=true
   android.enableJetifier=true
   ```

---

### 6. iOS build fails

**Symptoms:**
```
Error: GoogleService-Info.plist not found
```

**Solution:**
1. Download `GoogleService-Info.plist` from Firebase Console
2. Open `ios/Runner.xcworkspace` in Xcode (not .xcodeproj!)
3. Drag `GoogleService-Info.plist` into Runner folder
4. Check these options:
   - ✅ Copy items if needed
   - ✅ Create groups
   - ✅ Target: Runner
5. Click Finish
6. Run from Xcode or:
   ```bash
   cd ios
   pod install
   cd ..
   flutter run
   ```

---

### 7. Chat history doesn't persist

**Symptoms:**
- Messages disappear after closing app
- No data in Firestore Console
- Can send messages but they don't save

**Diagnosis Checklist:**

**Step 1: Check User Authentication**
```dart
// Add debug print in chat_screen.dart
print('User logged in: ${context.read<AuthProvider>().isLoggedIn}');
print('User ID: ${context.read<AuthProvider>().userId}');
```
- If `isLoggedIn` is false → User in guest mode, sign up/login required
- If `userId` is null → Authentication issue

**Step 2: Check Internet Connection**
- Firebase requires internet to sync
- Test: Open Firebase Console in browser
- If offline, data won't save

**Step 3: Check Firestore Console**
1. Firebase Console → Firestore Database
2. Look for `users` collection
3. Open your user document
4. Check if `chatHistory` field exists

**Step 4: Check Console for Errors**
```bash
flutter run
# Look for errors like:
# - "permission-denied"
# - "network-request-failed"
# - "Error saving chat history"
```

**Solutions:**
- **Not logged in?** → Login/Signup first
- **Permission denied?** → Fix security rules (see #4)
- **Network error?** → Check internet connection
- **No errors but not saving?** → Check `chat_history_service.dart` implementation

---

### 8. "FirebaseException: Project not found"

**Symptoms:**
```
[core/project-not-found] Firebase project not found
```

**Causes:**
- Wrong project ID in configuration
- Project deleted in Firebase Console
- Configuration file from different project

**Solution:**
1. Verify project exists: https://console.firebase.google.com/
2. Check `firebase_options.dart` → `projectId` matches Firebase Console
3. Re-run: `flutterfire configure`
4. Or manually re-download config files

---

### 9. Web app doesn't connect to Firebase

**Symptoms:**
- Web build works but Firebase features don't
- No errors in console
- Authentication doesn't work on web

**Solution:**

**Fix 1: Check firebase_options.dart**
```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'AIza...',  // Must be real value, not "YOUR_API_KEY"
  appId: '1:123...',
  // ... etc
);
```

**Fix 2: Enable authentication domain**
1. Firebase Console → Authentication → Settings
2. Scroll to "Authorized domains"
3. Add: `localhost`
4. Add your hosting domain if deployed

**Fix 3: Clear browser cache**
- Press F12 → Application → Clear storage
- Or use Incognito mode

---

### 10. "FlutterFire command not found"

**Symptoms:**
```bash
flutterfire configure
# Error: 'flutterfire' is not recognized
```

**Solution:**

**Step 1: Install FlutterFire CLI**
```bash
dart pub global activate flutterfire_cli
```

**Step 2: Add to PATH**

**Windows:**
Add to PATH: `%USERPROFILE%\AppData\Local\Pub\Cache\bin`

**Mac/Linux:**
Add to `~/.bashrc` or `~/.zshrc`:
```bash
export PATH="$PATH":"$HOME/.pub-cache/bin"
```
Then: `source ~/.bashrc`

**Step 3: Verify**
```bash
flutterfire --version
```

---

### 11. Data shows in Firebase but not in app

**Symptoms:**
- Can see data in Firestore Console
- App shows empty chat history
- No errors in console

**Solutions:**

**Fix 1: Check data structure**
Firestore data should be:
```
users/{userId}/
  chatHistory: {
    "rizal_history": [
      { role: "user", text: "Hello" },
      { role: "assistant", text: "Hi!" }
    ]
  }
```

**Fix 2: Verify user ID matches**
```dart
// In chat_screen.dart, add:
print('Looking for user: ${context.read<AuthProvider>().userId}');
```
- Check this ID matches document ID in Firestore

**Fix 3: Check _loadHistory() is called**
```dart
// In chat_screen.dart initState():
@override
void initState() {
  super.initState();
  _loadHistory();  // Must be here!
}
```

---

### 12. "Insufficient permissions" error

**Symptoms:**
```
[cloud_firestore/permission-denied] Missing or insufficient permissions
```

**Causes:**
- Security rules deny access
- User not authenticated
- Trying to access other user's data

**Debug Steps:**

**Step 1: Check authentication**
```dart
print(FirebaseAuth.instance.currentUser?.uid);
// Should print user ID, not null
```

**Step 2: Temporary test (DEVELOPMENT ONLY)**
Set Firestore rules to public (temporarily):
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if true;  // INSECURE - TESTING ONLY
    }
  }
}
```
- If this works → Problem is security rules
- If still fails → Different issue

**Step 3: Fix rules properly**
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null 
                        && request.auth.uid == userId;
    }
  }
}
```

---

## Debug Checklist

Use this to systematically debug issues:

```
□ Firebase project exists and is active
□ Authentication is enabled (Email/Password)
□ Firestore database is created
□ Security rules are published
□ Config files in correct locations:
  □ android/app/google-services.json (Android)
  □ ios/Runner/GoogleService-Info.plist (iOS)
  □ lib/firebase_options.dart (All platforms)
□ Config files have real values (not placeholders)
□ Firebase packages in pubspec.yaml:
  □ firebase_core: ^3.8.0
  □ firebase_auth: ^5.2.0
  □ cloud_firestore: ^5.4.0
□ Firebase initialized in main.dart
□ flutter pub get has been run
□ flutter clean has been run
□ Internet connection is working
□ User is logged in (not guest mode)
□ No errors in terminal/console
```

---

## Getting More Help

### Enable Debug Logging

**In lib/main.dart:**
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Enable Firebase debug logging
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Print debug info
  print('Firebase initialized');
  print('Auth instance: ${FirebaseAuth.instance}');
  print('Firestore instance: ${FirebaseFirestore.instance}');
  
  runApp(MyApp());
}
```

### Check Firebase Status
```bash
# In terminal
flutter run --verbose

# Look for lines like:
# [+] Firebase initialized successfully
# [+] Using Firebase project: your-project-id
```

### Useful Commands
```bash
# Check Flutter setup
flutter doctor -v

# Check Firebase CLI
firebase projects:list

# Re-configure Firebase
flutterfire configure

# Clean and rebuild
flutter clean && flutter pub get && flutter run
```

---

## Still Having Issues?

1. **Read full setup guide:** `FIREBASE_STEP_BY_STEP.md`
2. **Check Firebase Console:** Look for error messages
3. **Check app logs:** Look for red error messages
4. **Verify all checkboxes** in Debug Checklist above
5. **Try on different platform:** Test on Android vs Web vs iOS

---

**Last Updated:** February 10, 2026
