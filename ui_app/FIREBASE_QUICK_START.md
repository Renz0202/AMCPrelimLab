# Quick Firebase Configuration Checklist

## ⚠️ ACTION REQUIRED

Your app has Firebase integrated, but needs actual Firebase project credentials to work.

## 🚀 Quick Setup (5 minutes)

### Option 1: Using FlutterFire CLI (Easiest)

```bash
# 1. Install FlutterFire CLI
c

# 2. Login to Firebase (opens browser)
c

# 3. Configure automatically (selects/creates project and updates all files)
flutterfire configure

# 4. Done! All configuration files are updated automatically
```

### Option 2: Manual Setup

#### Step 1: Create Firebase Project
1. Go to https://console.firebase.google.com/
2. Click "Add project" (or select existing)
3. Name it (e.g., "AI Persona Chat")
4. Disable Google Analytics (optional)
5. Click "Create project"

#### Step 2: Enable Services
1. **Authentication**:
   - Click "Authentication" → "Get Started"
   - Click "Email/Password" → Enable → Save
   
2. **Firestore**:
   - Click "Firestore Database" → "Create database"
   - Select "Start in test mode" (for development)
   - Choose location (e.g., us-central)
   - Click "Enable"

#### Step 3: Get Configuration

**For Android:**
1. Click gear icon → Project settings
2. Click "Add app" → Android icon
3. Package name: (check android/app/build.gradle for applicationId)
4. Download `google-services.json`
5. Move to: `android/app/google-services.json`

**For iOS:**
1. Click "Add app" → iOS icon
2. Bundle ID: `com.amcgroup.uiApp`
3. Download `GoogleService-Info.plist`
4. Move to: `ios/Runner/` (using Xcode)

**For Web:**
1. Click "Add app" → Web icon (</> symbol)
2. Register app name
3. Copy the config values
4. Update `lib/firebase_options.dart`:

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'AIza...',                    // From Firebase Console
  appId: '1:123...',                    // From Firebase Console
  messagingSenderId: '123...',          // From Firebase Console
  projectId: 'your-project-id',         // From Firebase Console
  authDomain: 'your-project-id.firebaseapp.com',
  storageBucket: 'your-project-id.appspot.com',
);

static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'AIza...',                    // From google-services.json
  appId: '1:123...',                    // From google-services.json
  messagingSenderId: '123...',          // From google-services.json
  projectId: 'your-project-id',         // From google-services.json
  storageBucket: 'your-project-id.appspot.com',
);

static const FirebaseOptions ios = FirebaseOptions(
  apiKey: 'AIza...',                    // From GoogleService-Info.plist
  appId: '1:123...',                    // From GoogleService-Info.plist
  messagingSenderId: '123...',          // From GoogleService-Info.plist
  projectId: 'your-project-id',         // From GoogleService-Info.plist
  storageBucket: 'your-project-id.appspot.com',
  iosBundleId: 'com.amcgroup.uiApp',
);
```

## ✅ Verify Setup

Run your app:
```bash
flutter clean
flutter pub get
flutter run
```

Test:
1. Click "Sign Up" → Create account
2. Check Firebase Console → Authentication (user should appear)
3. Send a chat message
4. Check Firebase Console → Firestore → users collection
5. Restart app → Chat history should persist

## 🔒 Security Rules (Important!)

In Firebase Console → Firestore → Rules, add:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

Click "Publish" to save.

## 📱 Current File Status

✅ `lib/auth_provider.dart` - Authentication logic ready
✅ `lib/services/chat_history_service.dart` - Firestore integration ready  
✅ `lib/screens/login_screen.dart` - Login UI ready
✅ `lib/screens/signup_screen.dart` - Signup UI ready
❌ `lib/firebase_options.dart` - **NEEDS YOUR PROJECT VALUES**
❌ `android/app/google-services.json` - **NEEDS TO BE ADDED**
❌ `ios/Runner/GoogleService-Info.plist` - **NEEDS TO BE ADDED**

## 🆘 Common Issues

**Error: "No Firebase App has been created"**
→ Run `flutterfire configure` or update `firebase_options.dart`

**Error: "Please enable Email/Password"**
→ Firebase Console → Authentication → Enable Email/Password

**Chat history not saving**
→ Check user is logged in (not guest mode)
→ Check Firestore is enabled

**Build fails on Android**
→ Make sure `google-services.json` is in `android/app/`
→ Run `flutter clean && flutter pub get`

## 📚 Documentation

- Full guide: See `FIREBASE_SETUP.md`
- Firebase: https://console.firebase.google.com/
- FlutterFire: https://firebase.flutter.dev/

---

**Need Help?** Read the detailed guide in `FIREBASE_SETUP.md`
