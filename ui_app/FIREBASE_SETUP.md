# Firebase Integration Setup Guide

## Current Status ✅

Your Flutter app **already has Firebase integrated** with the following features:

### ✅ Completed Features

1. **Firebase Authentication** - Fully integrated
   - Sign up with email/password
   - Login with email/password
   - User session management
   - Auto-login on app restart

2. **Cloud Firestore** - Fully integrated
   - Chat history storage per user
   - Real-time sync capability
   - User profile storage

3. **UI Components** - Complete
   - Login screen (`lib/screens/login_screen.dart`)
   - Signup screen (`lib/screens/signup_screen.dart`)
   - Authentication provider (`lib/auth_provider.dart`)
   - Chat history service (`lib/services/chat_history_service.dart`)

### 🔧 Recent Fixes Applied

1. **Fixed chat history loading** - Updated type casting to prevent runtime errors
2. **Fixed chat history saving** - Standardized data structure using 'text' field
3. **Improved error handling** - Better error messages and null safety

---

## Firebase Configuration Required

To make the Firebase features work, you need to configure your Firebase project:

### Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project" or select existing project
3. Follow the setup wizard

### Step 2: Enable Authentication

1. In Firebase Console, go to **Authentication**
2. Click **Get Started**
3. Enable **Email/Password** sign-in method

### Step 3: Enable Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click **Create Database**
3. Choose **Start in production mode** (or test mode for development)
4. Select your preferred location
5. Click **Enable**

### Step 4: Add Firebase Configuration

#### For Android:

1. In Firebase Console, add an **Android app**
2. Package name: Check `android/app/build.gradle` for `applicationId`
3. Download `google-services.json`
4. Place it in `android/app/` directory
5. Verify `android/build.gradle` has:
   ```gradle
   classpath 'com.google.gms:google-services:4.3.15'
   ```
6. Verify `android/app/build.gradle` has:
   ```gradle
   apply plugin: 'com.google.android.gms.google-services'
   ```

#### For iOS:

1. In Firebase Console, add an **iOS app**
2. Bundle ID: `com.amcgroup.uiApp` (or check `ios/Runner.xcodeproj`)
3. Download `GoogleService-Info.plist`
4. Add to `ios/Runner/` directory in Xcode

#### For Web:

1. In Firebase Console, add a **Web app**
2. Copy the Firebase configuration
3. Update `lib/firebase_options.dart` with your actual values:
   ```dart
   static const FirebaseOptions web = FirebaseOptions(
     apiKey: 'YOUR_ACTUAL_API_KEY',
     appId: 'YOUR_ACTUAL_APP_ID',
     messagingSenderId: 'YOUR_ACTUAL_SENDER_ID',
     projectId: 'YOUR_ACTUAL_PROJECT_ID',
     authDomain: 'YOUR_PROJECT_ID.firebaseapp.com',
     storageBucket: 'YOUR_PROJECT_ID.appspot.com',
   );
   ```

#### Alternative: Use FlutterFire CLI (Recommended)

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase for all platforms
flutterfire configure
```

This will automatically:
- Create/select Firebase project
- Generate `firebase_options.dart` with correct values
- Download platform-specific config files
- Set up all platforms at once

---

## How It Works

### User Authentication Flow

```
Landing Screen
    ↓
User clicks "Sign Up" or "Login"
    ↓
AuthProvider.signup() or AuthProvider.login()
    ↓
FirebaseAuth creates/authenticates user
    ↓
User data saved to Firestore (on signup)
    ↓
User redirected to Home Screen
```

### Chat History Flow

```
User sends message in ChatScreen
    ↓
Message displayed in UI
    ↓
ChatHistoryService.saveHistory()
    ↓
Data saved to Firestore:
  users/{userId}/chatHistory/{personaKey}/messages[]
    ↓
On next app open:
ChatHistoryService.loadHistory()
    ↓
Messages restored for each persona
```

### Firestore Data Structure

```
users/
  {userId}/
    - email: "user@example.com"
    - name: "John Doe"
    - createdAt: Timestamp
    - chatHistory:
        {personaKey}: [
          { role: "user", text: "Hello" },
          { role: "assistant", text: "Hi there!" }
        ]
```

---

## Testing the Integration

### 1. Test Authentication

```dart
// Sign up new user
await AuthProvider().signup(
  'test@example.com',
  'password123',
  'Test User'
);

// Login existing user
await AuthProvider().login(
  'test@example.com',
  'password123'
);

// Check login status
bool isLoggedIn = AuthProvider().isLoggedIn;
String? userId = AuthProvider().userId;
```

### 2. Test Chat History

```dart
// Save chat history
await ChatHistoryService.saveHistory({
  'rizal_history': [
    {'role': 'user', 'text': 'Hello'},
    {'role': 'assistant', 'text': 'Hi!'}
  ]
});

// Load chat history
final history = await ChatHistoryService.loadHistory();
print(history['rizal_history']); // Should show saved messages
```

### 3. Verify in Firebase Console

1. Go to Firebase Console → Authentication
2. Check if new users appear after signup
3. Go to Firestore Database
4. Check `users` collection for user documents
5. Verify `chatHistory` field contains messages

---

## Firestore Security Rules

Add these rules in Firebase Console → Firestore → Rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can only read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

---

## Troubleshooting

### Issue: "No Firebase App has been created"
**Solution**: Make sure `firebase_options.dart` has valid configuration values

### Issue: Authentication fails
**Solution**: 
- Check Email/Password is enabled in Firebase Console
- Verify internet connection
- Check Firebase project is active

### Issue: Chat history not saving
**Solution**:
- Verify user is logged in (`AuthProvider.isLoggedIn`)
- Check Firestore is enabled in Firebase Console
- Review Firestore security rules

### Issue: Build errors on Android
**Solution**:
- Ensure `google-services.json` is in `android/app/`
- Run `flutter clean && flutter pub get`
- Check `build.gradle` files have Google Services plugin

---

## Next Steps

1. **Configure Firebase Project** using steps above
2. **Test authentication** - Try signing up and logging in
3. **Test chat history** - Send messages and restart app to verify persistence
4. **Deploy security rules** - Protect user data in production
5. **Optional enhancements**:
   - Add password reset functionality
   - Add Google Sign-In
   - Add profile picture upload
   - Add real-time message sync across devices

---

## Code Summary

### Main Files

- `lib/main.dart` - Firebase initialization
- `lib/auth_provider.dart` - Authentication logic
- `lib/services/chat_history_service.dart` - Chat history persistence
- `lib/screens/login_screen.dart` - Login UI
- `lib/screens/signup_screen.dart` - Signup UI
- `lib/screens/chat_screen.dart` - Chat interface with history
- `lib/firebase_options.dart` - Firebase configuration

### Dependencies (in pubspec.yaml)

```yaml
dependencies:
  firebase_core: ^3.8.0        # Firebase SDK
  firebase_auth: ^5.2.0        # Authentication
  cloud_firestore: ^5.4.0      # Database
  provider: ^6.1.5+1           # State management
```

---

## Support

For Firebase-specific issues:
- [Firebase Documentation](https://firebase.google.com/docs)
- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Firebase Console](https://console.firebase.google.com/)

For Flutter issues:
- [Flutter Documentation](https://docs.flutter.dev/)
- [pub.dev packages](https://pub.dev/)
