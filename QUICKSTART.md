# Tapit - Quick Start Guide

## 🎯 Project Overview

**Tapit** is a Flutter app for the Dreamflow Hackathon that enables NFC-based networking at events.

**Current Status:** ✅ Project structure initialized with core architecture

## 📁 What's Been Set Up

### ✅ Completed
- Project structure with clean architecture
- All dependencies in `pubspec.yaml`
- Core app files (main.dart, app.dart)
- Theme system with brand colors
- GoRouter navigation setup
- Firebase integration template
- Dependency injection with get_it
- Data models (User, Event, Profile, Connection)
- Repository layer for all features
- NFC service implementation
- Offline caching service
- Auth screens (Login, Signup, Splash)
- Placeholder screens for all features

### ⏳ To Do Next

1. **Run `flutterfire configure`** to set up Firebase
2. **Implement auth logic** - Connect login/signup to Firebase Auth
3. **Build event screens** - List and detail views
4. **Create profile forms** - Event profile creation UI
5. **Implement NFC flows** - Write and scan functionality
6. **Build connections UI** - Request, accept, reject flows
7. **Add analytics** - Dashboard for organizers

## 🚀 Next Steps

### 1. Initial Setup (5 minutes)

```bash
# Install dependencies
flutter pub get

# Configure Firebase (creates firebase_options.dart)
flutterfire configure

# Run the app
flutter run
```

### 2. Firebase Console Setup (10 minutes)

Go to [Firebase Console](https://console.firebase.google.com) and:

1. **Authentication**
   - Enable Email/Password
   - Enable Phone (optional for MVP)

2. **Firestore**
   - Create database
   - Start in test mode for now

3. **Storage**
   - Enable for profile pictures

### 3. Test Current Build

The app should:
- ✅ Launch with splash screen
- ✅ Navigate to login screen
- ✅ Show signup form
- ⚠️ Login/signup won't work yet (needs Firebase auth implementation)

## 📝 Implementation Priority

### Week 1: Core Networking Flow

**Day 1-2: Authentication**
- [ ] Wire up login screen to Firebase Auth
- [ ] Wire up signup screen
- [ ] Add auth state management with Riverpod
- [ ] Implement logout

**Day 3-4: Events & Profiles**
- [ ] Implement event list screen
- [ ] Implement event detail screen
- [ ] Build profile creation form
- [ ] Add image picker for profile picture
- [ ] Connect to Firestore

**Day 5-7: NFC Implementation**
- [ ] Implement NFC write screen
- [ ] Implement NFC scan screen
- [ ] Test with real NFC tags
- [ ] Add QR fallback

### Week 2: Connections & Polish

**Day 8-10: Connections**
- [ ] Build profile view modal
- [ ] Implement connection request flow
- [ ] Build connections list screen
- [ ] Add context notes feature

**Day 11-12: Analytics**
- [ ] Build organizer dashboard
- [ ] Show tap statistics
- [ ] Display connection graph
- [ ] Add tech stack analysis

**Day 13-14: Polish**
- [ ] UI/UX improvements
- [ ] Add animations
- [ ] Error handling
- [ ] Offline mode testing
- [ ] Final testing

## 🏗️ Key Files to Understand

### Entry Point
- `lib/main.dart` - App initialization
- `lib/app.dart` - Root widget with routing

### Core
- `lib/core/router/app_router.dart` - All routes defined here
- `lib/core/theme/app_theme.dart` - App styling
- `lib/core/di/injection.dart` - Dependency injection setup

### Features (Clean Architecture)
```
features/[feature_name]/
  ├── data/            # Repositories, API calls
  ├── domain/          # Business logic, entities
  └── presentation/    # UI screens, widgets, state
```

### Shared
- `lib/shared/models/` - Data models used across features
- `lib/shared/services/` - Shared services (offline, etc.)

## 🔧 Modifying the App

### Adding a New Screen

1. Create screen file in `lib/features/[feature]/presentation/`
2. Add route in `lib/core/router/app_router.dart`
3. Navigate using: `context.go('/your-route')`

### Adding Firebase Data

1. Model is already in `lib/shared/models/`
2. Repository is in `lib/features/[feature]/data/`
3. Use repository in your UI with Riverpod provider

### Example: Fetch Events

```dart
// In your screen
final events = ref.watch(eventsProvider);

events.when(
  data: (eventList) => ListView(...),
  loading: () => CircularProgressIndicator(),
  error: (err, _) => Text('Error: $err'),
);
```

## 🧪 Testing

### Manual Testing Checklist

- [ ] App launches without errors
- [ ] Can navigate between screens
- [ ] Firebase connection works
- [ ] Can create account
- [ ] Can login
- [ ] Can create event profile
- [ ] Can write to NFC tag (needs physical tag)
- [ ] Can read from NFC tag
- [ ] Can request connection
- [ ] Can accept/reject connection

### NFC Testing

**Requirements:**
- Real Android device with NFC (or iPhone 7+)
- Blank NFC tags (NTAG213/215)

**How to Test:**
1. Run app on physical device
2. Go to Write Badge screen
3. Hold phone to NFC tag
4. Should write profile URL to tag
5. Go to Scan Badge screen
6. Tap tag again
7. Should read and show profile

## 📚 Learning Resources

### Flutter
- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter Widget Catalog](https://flutter.dev/docs/development/ui/widgets)

### State Management
- [Riverpod Documentation](https://riverpod.dev)
- [Riverpod Tutorial](https://codewithandrea.com/articles/flutter-state-management-riverpod/)

### Firebase
- [FlutterFire Documentation](https://firebase.flutter.dev)
- [Firestore Tutorial](https://firebase.google.com/docs/firestore/quickstart)

### NFC
- [nfc_manager Plugin](https://pub.dev/packages/nfc_manager)
- [NFC Basics](https://developer.android.com/guide/topics/connectivity/nfc/nfc)

## 🐛 Common Issues & Fixes

### "Firebase not initialized"
```bash
flutterfire configure
```

### Build errors after pulling changes
```bash
flutter clean
flutter pub get
```

### iOS pod install issues
```bash
cd ios
pod install --repo-update
cd ..
```

### Hot reload not working
Press `R` in terminal to hot restart

## 💡 Tips

1. **Use hot reload** - Press `r` in terminal during development
2. **Check Firebase Console** - Monitor data in real-time
3. **Use Flutter DevTools** - Widget inspector, performance profiling
4. **Test on real devices** - NFC won't work on emulators
5. **Commit often** - Save progress with git

## 🎨 Customization

### Change Brand Colors
Edit `lib/core/theme/app_theme.dart`:
```dart
static const Color primaryColor = Color(0xFF6C63FF);
static const Color secondaryColor = Color(0xFF00D9FF);
```

### Change App Name
1. `pubspec.yaml` - change `name:`
2. Android: `android/app/src/main/AndroidManifest.xml`
3. iOS: `ios/Runner/Info.plist`

## 📞 Getting Help

1. **Check README.md** - Comprehensive documentation
2. **Read SETUP.md** - Detailed setup instructions
3. **Code comments** - Inline documentation
4. **Google/StackOverflow** - Most Flutter issues are documented

## 🎯 Hackathon Goals

**MVP (Minimum Viable Product):**
- ✅ User can create account
- ✅ User can create event profile
- ✅ User can write profile to NFC badge
- ✅ User can scan badge and see profile
- ✅ User can request connection
- ✅ User can accept/reject connections
- ✅ Organizer can see basic analytics

**Stretch Goals:**
- QR code fallback
- Offline mode
- AI recommendations
- Connection notes
- Export contacts

---

**Ready to build? Start with `flutterfire configure` and then implement authentication!** 🚀
