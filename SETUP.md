# Setup Instructions

## Prerequisites

1. **Flutter SDK**: Download from [flutter.dev](https://flutter.dev)
   ```bash
   flutter --version  # Should be 3.16+
   ```

2. **Firebase CLI**:
   ```bash
   npm install -g firebase-tools
   dart pub global activate flutterfire_cli
   ```

3. **Development Tools**:
   - Android Studio (for Android development)
   - Xcode (for iOS development - Mac only)
   - VS Code with Flutter extension

## Step-by-Step Setup

### 1. Firebase Configuration

```bash
# Login to Firebase
firebase login

# Create new Firebase project or use existing one
# Go to console.firebase.google.com

# Configure FlutterFire
flutterfire configure
# Select your Firebase project
# Choose platforms (Android, iOS)
# This creates lib/firebase_options.dart
```

### 2. Enable Firebase Services

Go to [Firebase Console](https://console.firebase.google.com):

1. **Authentication**
   - Enable Email/Password
   - Enable Phone authentication

2. **Firestore Database**
   - Create database in production mode
   - Deploy security rules (see `firestore.rules`)

3. **Storage**
   - Enable Firebase Storage
   - Deploy storage rules

4. **Cloud Messaging** (for notifications)
   - No additional setup needed

### 3. Install Dependencies

```bash
cd tapit
flutter pub get
```

### 4. Platform-Specific Setup

#### Android

1. Open `android/app/build.gradle`
2. Ensure `minSdkVersion` is 21 or higher
3. Add NFC permissions in `AndroidManifest.xml` (already added)

#### iOS

1. Open `ios/Runner.xcworkspace` in Xcode
2. Set deployment target to iOS 13.0+
3. Add NFC capability:
   - Select Runner target
   - Signing & Capabilities
   - Add "Near Field Communication Tag Reading"
4. Info.plist already has NFC usage description

### 5. Run the App

```bash
# Check devices
flutter devices

# Run on connected device
flutter run

# Or run specific platform
flutter run -d android
flutter run -d ios
```

## Firebase Security Rules

### Firestore Rules

Create `firestore.rules`:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Users collection
    match /users/{userId} {
      allow read: if request.auth != null;
      allow create: if request.auth.uid == userId;
      allow update: if request.auth.uid == userId;
    }
    
    // Events collection
    match /events/{eventId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update: if request.auth.uid == resource.data.organizer_id;
    }
    
    // Event profiles
    match /event_profiles/{profileId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update: if request.auth.uid == resource.data.user_id;
    }
    
    // Connections
    match /connections/{connectionId} {
      allow read: if request.auth != null && 
        (request.auth.uid == resource.data.requester_id || 
         request.auth.uid == resource.data.recipient_id);
      allow create: if request.auth != null;
      allow update: if request.auth.uid == resource.data.recipient_id;
    }
  }
}
```

Deploy rules:
```bash
firebase deploy --only firestore:rules
```

## Testing NFC

### Requirements
- **Android**: NFC-enabled device (real device, not emulator)
- **iOS**: iPhone 7 or newer

### Test NFC Tags
Order blank NFC tags:
- NTAG213/215/216 (recommended)
- Mifare Classic also works
- Buy from Amazon/AliExpress (~$10 for 10 tags)

### Testing Steps

1. Run app on NFC-enabled device
2. Navigate to "Write Badge" screen
3. Hold phone near NFC tag
4. App writes profile data to tag
5. Navigate to "Scan Badge" screen
6. Tap tag again to read profile

## Troubleshooting

### "Firebase not configured"
- Run `flutterfire configure` again
- Ensure `firebase_options.dart` exists
- Check Firebase console for correct setup

### "NFC not available"
- Test on real device (not emulator)
- Check device has NFC capability
- Enable NFC in device settings

### Build errors
```bash
flutter clean
flutter pub get
flutter run
```

### iOS build issues
```bash
cd ios
pod install --repo-update
cd ..
flutter run
```

## Environment Variables (Optional)

Create `.env` file:
```env
API_URL=https://api.tapit.app
WEB_URL=https://tapit.app
SENTRY_DSN=your_sentry_dsn
```

Install `flutter_dotenv` and load in `main.dart` if using env vars.

## Next Steps

1. Complete Firebase setup
2. Test authentication flow
3. Implement profile creation
4. Test NFC read/write
5. Implement connections
6. Add analytics

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [NFC Manager Plugin](https://pub.dev/packages/nfc_manager)
- [GoRouter Documentation](https://pub.dev/packages/go_router)

## Need Help?

- Check the README.md
- Review code comments
- Search StackOverflow
- Ask in Dreamflow Discord
