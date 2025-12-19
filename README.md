# Tapit 🎯

**Event-native networking platform that turns badges into smart identities**

Tapit is a Flutter-based mobile application designed for Dreamflow Hackathon that enables instant, consent-based networking at tech events using NFC badges.

## 🌟 Key Features

- **NFC Badge Networking**: Instant profile sharing via NFC tap
- **Event-Scoped Profiles**: Temporary identities tied to specific events
- **Smart Connections**: Consent-based connection requests with context
- **Context Memory**: Add notes about where and how you met people
- **QR Fallback**: Works even without NFC-enabled phones
- **Offline Mode**: Cache profiles and sync later
- **Organizer Dashboard**: Real-time analytics and networking insights

## 🏗️ Architecture

```
lib/
├── core/                  # App-wide utilities
│   ├── constants/        # Constants and configs
│   ├── theme/            # App theme
│   ├── router/           # Navigation (GoRouter)
│   ├── utils/            # Helper functions
│   └── di/               # Dependency injection
│
├── features/             # Feature-based modules
│   ├── auth/             # Authentication
│   ├── events/           # Event management
│   ├── profile/          # User profiles
│   ├── nfc/              # NFC functionality
│   ├── connections/      # Connection requests
│   └── analytics/        # Event analytics
│
└── shared/               # Shared across features
    ├── models/           # Data models
    ├── widgets/          # Reusable widgets
    └── services/         # Shared services
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.16 or higher
- Dart 3.2 or higher
- Android Studio / Xcode
- Firebase account

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/tapit.git
   cd tapit
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   ```bash
   # Install FlutterFire CLI
   dart pub global activate flutterfire_cli
   
   # Configure Firebase for your project
   flutterfire configure
   ```
   
   This will create `firebase_options.dart` with your Firebase configuration.

4. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Platform Support

- ✅ Android (API 21+)
- ✅ iOS (iOS 13+)
- ⚠️ NFC requires:
  - Android: NFC-enabled device
  - iOS: iPhone 7 or newer

## 🔧 Configuration

### Firebase Setup

1. Create a Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
2. Enable Authentication (Email/Password, Phone)
3. Create Firestore database
4. Add Android/iOS apps to Firebase project
5. Run `flutterfire configure`

### NFC Configuration

**Android** - Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.NFC" />
<uses-feature android:name="android.hardware.nfc" android:required="false" />
```

**iOS** - Add to `ios/Runner/Info.plist`:
```xml
<key>NFCReaderUsageDescription</key>
<string>We need NFC to read event badges</string>
<key>com.apple.developer.nfc.readersession.formats</key>
<array>
    <string>NDEF</string>
</array>
```

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter 3.16+ |
| State Management | Riverpod |
| Navigation | GoRouter |
| Backend | Firebase (Auth, Firestore, Storage) |
| NFC | nfc_manager |
| QR Code | qr_flutter, mobile_scanner |
| Local Storage | Hive |
| DI | get_it, injectable |

## 📊 Database Schema

### Collections

- **users** - User accounts
- **events** - Event information
- **event_profiles** - User profiles per event
- **connections** - Connection relationships
- **nfc_badges** - Badge assignments
- **taps** - Analytics data

## 🎯 Roadmap

### MVP (Hackathon Ready)
- [x] Project setup
- [ ] Authentication (Email/Phone)
- [ ] Event profile creation
- [ ] NFC write/read
- [ ] Connection requests
- [ ] Basic analytics

### Phase 2
- [ ] QR code fallback
- [ ] Offline mode
- [ ] Push notifications
- [ ] Advanced analytics
- [ ] AI recommendations

### Phase 3
- [ ] Web preview
- [ ] Admin portal
- [ ] Event templates
- [ ] Export connections
- [ ] API access

## 🤝 Contributing

This is a hackathon project. Contributions welcome after initial submission!

## 📄 License

MIT License - feel free to use for your own events!

## 👥 Team

Built for Dreamflow Hackathon 2025

## 🔗 Links

- [Figma Design](#) (Coming soon)
- [API Documentation](#) (Coming soon)
- [Demo Video](#) (Coming soon)

## 📞 Support

For questions or support, reach out to [your-email@example.com]

---

**Made with ❤️ for Dreamflow Hackathon**
