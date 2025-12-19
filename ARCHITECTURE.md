# Tapit - Architecture Visualization

## 🏗️ Application Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                         USER DEVICE                          │
│  ┌────────────────────────────────────────────────────────┐ │
│  │                    Tapit Mobile App                     │ │
│  │                    (Flutter + Dart)                     │ │
│  └────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
        ┌──────────────────────────────────────────┐
        │          Presentation Layer              │
        │  ┌────────────────────────────────────┐  │
        │  │         UI Screens (12+)           │  │
        │  │   • Auth (Login, Signup, Splash)   │  │
        │  │   • Events (List, Detail)          │  │
        │  │   • Profile (Create, View)         │  │
        │  │   • NFC (Write, Scan)              │  │
        │  │   • Connections (List, Detail)     │  │
        │  │   • Analytics (Dashboard)          │  │
        │  └────────────────────────────────────┘  │
        │                                          │
        │  ┌────────────────────────────────────┐  │
        │  │     State Management (Riverpod)    │  │
        │  │   • AuthProvider                   │  │
        │  │   • EventProvider                  │  │
        │  │   • ProfileProvider                │  │
        │  │   • ConnectionProvider             │  │
        │  └────────────────────────────────────┘  │
        └──────────────────────────────────────────┘
                              │
                              ▼
        ┌──────────────────────────────────────────┐
        │           Domain Layer (Optional)         │
        │         • Business Logic                  │
        │         • Use Cases                       │
        │         • Entities                        │
        └──────────────────────────────────────────┘
                              │
                              ▼
        ┌──────────────────────────────────────────┐
        │              Data Layer                   │
        │  ┌────────────────────────────────────┐  │
        │  │          Repositories              │  │
        │  │   • AuthRepository                 │  │
        │  │   • EventRepository                │  │
        │  │   • ProfileRepository              │  │
        │  │   • ConnectionRepository           │  │
        │  └────────────────────────────────────┘  │
        │                                          │
        │  ┌────────────────────────────────────┐  │
        │  │           Services                 │  │
        │  │   • NfcService (NFC Read/Write)    │  │
        │  │   • OfflineService (Cache)         │  │
        │  └────────────────────────────────────┘  │
        │                                          │
        │  ┌────────────────────────────────────┐  │
        │  │            Models                  │  │
        │  │   • UserModel                      │  │
        │  │   • EventModel                     │  │
        │  │   • EventProfileModel              │  │
        │  │   • ConnectionModel                │  │
        │  └────────────────────────────────────┘  │
        └──────────────────────────────────────────┘
                              │
          ┌───────────────────┼───────────────────┐
          │                   │                   │
          ▼                   ▼                   ▼
   ┌─────────────┐    ┌─────────────┐    ┌─────────────┐
   │   Firebase  │    │     NFC     │    │    Local    │
   │   Backend   │    │  Hardware   │    │   Storage   │
   ├─────────────┤    ├─────────────┤    ├─────────────┤
   │• Auth       │    │• NFC Tags   │    │• Hive DB    │
   │• Firestore  │    │• Reader     │    │• Cache      │
   │• Storage    │    │• Writer     │    │• Queue      │
   │• Analytics  │    └─────────────┘    └─────────────┘
   │• Messaging  │
   └─────────────┘
```

## 📱 User Flow Diagram

```
                    ┌──────────────┐
                    │ Splash Screen│
                    └───────┬──────┘
                            │
                  ┌─────────┴─────────┐
                  │                   │
            Not Logged In        Logged In
                  │                   │
                  ▼                   ▼
          ┌──────────────┐    ┌──────────────┐
          │ Login/Signup │    │  Event List  │
          └───────┬──────┘    └───────┬──────┘
                  │                   │
                  └─────────┬─────────┘
                            │
                            ▼
                    ┌──────────────┐
                    │ Event Detail │
                    └───────┬──────┘
                            │
                  ┌─────────┴─────────┐
                  │                   │
         Has Profile            No Profile
                  │                   │
                  │                   ▼
                  │          ┌──────────────────┐
                  │          │ Create Profile   │
                  │          └────────┬─────────┘
                  │                   │
                  └─────────┬─────────┘
                            │
                            ▼
                ┌──────────────────────┐
                │   Badge Management   │
                └───────┬──────────────┘
                        │
        ┌───────────────┼───────────────┐
        │               │               │
        ▼               ▼               ▼
  ┌──────────┐   ┌──────────┐   ┌──────────┐
  │   Write  │   │   Scan   │   │Show QR   │
  │  Badge   │   │  Badge   │   │   Code   │
  └────┬─────┘   └────┬─────┘   └──────────┘
       │              │
       │              ▼
       │     ┌──────────────────┐
       │     │  View Profile    │
       │     └────────┬─────────┘
       │              │
       │              ▼
       │     ┌──────────────────┐
       │     │Request Connection│
       │     └────────┬─────────┘
       │              │
       └──────────────┴──────────────┐
                                     │
                                     ▼
                          ┌──────────────────┐
                          │  Connections     │
                          │  • Pending       │
                          │  • Accepted      │
                          │  • Add Notes     │
                          └──────────────────┘
```

## 🗄️ Database Schema

```
Firestore Collections:
────────────────────

users/
  {userId}/
    ├─ email: string
    ├─ display_name: string
    ├─ phone_number: string?
    ├─ profile_picture_url: string?
    ├─ created_at: timestamp
    └─ last_seen: timestamp?

events/
  {eventId}/
    ├─ name: string
    ├─ slug: string (unique)
    ├─ description: string
    ├─ start_date: timestamp
    ├─ end_date: timestamp
    ├─ location: string
    ├─ organizer_id: string (→ users)
    ├─ nfc_enabled: boolean
    ├─ qr_enabled: boolean
    ├─ status: string (active/ended)
    └─ created_at: timestamp

event_profiles/
  {profileId}/
    ├─ user_id: string (→ users)
    ├─ event_id: string (→ events)
    ├─ role: string
    ├─ display_name: string
    ├─ title: string?
    ├─ company: string?
    ├─ bio: string
    ├─ tech_stack: array<string>
    ├─ interests: array<string>
    ├─ links: map<string, string>
    ├─ privacy_settings: map
    ├─ profile_picture_url: string?
    └─ created_at: timestamp

connections/
  {connectionId}/
    ├─ event_id: string (→ events)
    ├─ requester_id: string (→ users)
    ├─ recipient_id: string (→ users)
    ├─ status: string (pending/accepted/rejected)
    ├─ context_note: string?
    ├─ location_met: string?
    ├─ tags: array<string>
    ├─ requested_at: timestamp
    └─ responded_at: timestamp?
```

## 🔄 Data Flow

### Example: NFC Tap Flow

```
1. User A writes profile to NFC badge
   │
   ├─ App → NfcService.writeProfileToNFC()
   │   └─ Writes: {event_id, profile_id, timestamp}
   │
2. User B taps badge with phone
   │
   ├─ App → NfcService.readFromNFC()
   │   └─ Reads: {event_id, profile_id}
   │
   ├─ App → ProfileRepository.getEventProfile()
   │   └─ Firebase Firestore query
   │       └─ Returns: EventProfileModel
   │
   ├─ App shows Profile Modal
   │   └─ User B clicks "Connect"
   │
   ├─ App → ConnectionRepository.requestConnection()
   │   └─ Firestore.collection('connections').add()
   │       └─ Creates connection with status: 'pending'
   │
   ├─ Firebase → Push notification to User A
   │
3. User A receives notification
   │
   ├─ Opens app → Connections screen
   │
   ├─ Sees pending request from User B
   │
   ├─ Taps "Accept"
   │
   ├─ App → ConnectionRepository.acceptConnection()
   │   └─ Firestore updates status: 'accepted'
   │
   └─ Both users now have accepted connection
```

## 📦 Package Dependencies Map

```
Core Flutter Framework
  │
  ├─ State Management
  │   └─ flutter_riverpod
  │       └─ riverpod_annotation
  │
  ├─ Firebase Suite
  │   ├─ firebase_core
  │   ├─ firebase_auth
  │   ├─ cloud_firestore
  │   ├─ firebase_storage
  │   ├─ firebase_analytics
  │   └─ firebase_messaging
  │
  ├─ Hardware Integration
  │   ├─ nfc_manager (NFC)
  │   └─ permission_handler
  │
  ├─ QR Code
  │   ├─ qr_flutter (generate)
  │   └─ mobile_scanner (scan)
  │
  ├─ Navigation
  │   └─ go_router
  │
  ├─ Network
  │   ├─ dio
  │   └─ connectivity_plus
  │
  ├─ Local Storage
  │   ├─ hive
  │   ├─ hive_flutter
  │   └─ shared_preferences
  │
  ├─ UI/UX
  │   ├─ flutter_screenutil
  │   ├─ google_fonts
  │   ├─ flutter_svg
  │   ├─ cached_network_image
  │   ├─ shimmer
  │   └─ lottie
  │
  ├─ Media
  │   ├─ image_picker
  │   └─ image_cropper
  │
  ├─ Utilities
  │   ├─ intl
  │   ├─ uuid
  │   ├─ url_launcher
  │   └─ share_plus
  │
  └─ Dependency Injection
      ├─ get_it
      └─ injectable
```

## 🎯 Feature Completion Status

```
✅ Complete  🚧 In Progress  📝 Not Started

Feature Modules:
├─ ✅ Auth
│   ├─ ✅ Login UI
│   ├─ ✅ Signup UI
│   ├─ ✅ Splash Screen
│   ├─ ✅ AuthRepository
│   └─ 📝 Riverpod Integration
│
├─ 🚧 Events
│   ├─ ✅ Event Models
│   ├─ ✅ EventRepository
│   ├─ 📝 List Screen Implementation
│   └─ 📝 Detail Screen Implementation
│
├─ 🚧 Profile
│   ├─ ✅ Profile Models
│   ├─ ✅ ProfileRepository
│   ├─ 📝 Create Form
│   └─ 📝 View Screen
│
├─ ✅ NFC
│   ├─ ✅ NfcService (Complete)
│   ├─ 📝 Write Screen UI
│   └─ 📝 Scan Screen UI
│
├─ 🚧 Connections
│   ├─ ✅ Connection Models
│   ├─ ✅ ConnectionRepository
│   ├─ 📝 Request Flow
│   └─ 📝 List Screen
│
└─ 📝 Analytics
    ├─ 📝 Analytics Repository
    └─ 📝 Dashboard UI
```

## 🌐 Network Topology

```
                        Internet
                           │
            ┌──────────────┼──────────────┐
            │              │              │
            ▼              ▼              ▼
    ┌─────────────┐ ┌─────────────┐ ┌─────────────┐
    │  Firebase   │ │    CDN      │ │  Push       │
    │  Services   │ │  (Images)   │ │  Notif.     │
    └─────────────┘ └─────────────┘ └─────────────┘
            │
            │ HTTPS/WSS
            │
            ▼
    ┌─────────────────┐
    │   Mobile App    │
    │   (Flutter)     │
    └────────┬────────┘
             │
      ┌──────┴──────┐
      │             │
      ▼             ▼
┌──────────┐  ┌──────────┐
│Local DB  │  │NFC Reader│
│(Hive)    │  │          │
└──────────┘  └──────────┘
```

---

This architecture ensures:
- 🔒 **Secure**: Firebase security rules
- ⚡ **Fast**: Offline-first with caching
- 📱 **Native**: Platform-specific features
- 🔄 **Scalable**: Clean separation of concerns
- 🧪 **Testable**: Repository pattern
- 🎨 **Maintainable**: Feature-based structure
