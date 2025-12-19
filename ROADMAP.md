# Tapit - Development Roadmap & Task Breakdown

## 🎯 Hackathon Timeline: 48 Hours

### Day 1: Core Functionality (24 hours)

#### Hours 0-4: Setup & Authentication ✅
**Status: COMPLETED**

- [x] Project structure created
- [x] Dependencies configured
- [x] Firebase setup template ready
- [x] **TASK 1.1:** Run `flutterfire configure` (Manual setup required)
- [x] **TASK 1.2:** Implement AuthRepository integration with Riverpod
- [x] **TASK 1.3:** Wire up login screen to Firebase Auth
- [x] **TASK 1.4:** Wire up signup screen to Firebase Auth
- [x] **TASK 1.5:** Add auth state listener in splash screen
- [ ] **TASK 1.6:** Test login/logout flow (Needs Firebase config)

**Files to Edit:**
- `lib/features/auth/presentation/providers/auth_provider.dart` (create)
- `lib/features/auth/presentation/screens/login_screen.dart` (wire up)
- `lib/features/auth/presentation/screens/signup_screen.dart` (wire up)
- `lib/features/auth/presentation/screens/splash_screen.dart` (add auth check)

#### Hours 4-8: Events & Basic Profile ✅
**Status: COMPLETED**

- [x] **TASK 2.1:** Create event list provider
- [x] **TASK 2.2:** Implement event list screen with Firestore stream
- [ ] **TASK 2.3:** Create event detail screen (Pending)
- [x] **TASK 2.4:** Build profile creation form UI
- [x] **TASK 2.5:** Add tech stack multi-select widget
- [x] **TASK 2.6:** Implement profile picture upload
- [x] **TASK 2.7:** Wire up profile creation to Firestore
- [ ] **TASK 2.8:** Test profile creation flow (Needs Firebase config)

**Files to Edit:**
- `lib/features/events/presentation/event_list_screen.dart`
- `lib/features/events/presentation/event_detail_screen.dart`
- `lib/features/profile/presentation/create_profile_screen.dart`
- `lib/shared/widgets/tech_stack_selector.dart` (create)
- `lib/shared/widgets/link_input_section.dart` (create)

#### Hours 8-14: NFC Core Functionality ✅
**Status: COMPLETED**

- [x] **TASK 3.1:** Implement NFC write screen UI
- [x] **TASK 3.2:** Add NFC permission handling
- [x] **TASK 3.3:** Connect write screen to NfcService
- [x] **TASK 3.4:** Implement NFC scan screen UI
- [x] **TASK 3.5:** Add scanning animation
- [x] **TASK 3.6:** Connect scan screen to NfcService
- [ ] **TASK 3.7:** Show profile modal after scan (Pending)
- [ ] **TASK 3.8:** Test with physical NFC tags (Needs hardware)

**Files to Edit:**
- `lib/features/nfc/presentation/nfc_write_screen.dart`
- `lib/features/nfc/presentation/nfc_scan_screen.dart`
- `lib/features/profile/presentation/profile_view_screen.dart`
- `lib/shared/widgets/profile_modal.dart` (create)

#### Hours 14-20: Connections Flow ✅
**Status: Repository Complete, UI Implementation Needed**

- [ ] **TASK 4.1:** Build profile view modal with "Connect" button
- [ ] **TASK 4.2:** Implement connection request dialog
- [ ] **TASK 4.3:** Create connections list screen
- [ ] **TASK 4.4:** Add pending/accepted tabs
- [ ] **TASK 4.5:** Implement accept/reject buttons
- [ ] **TASK 4.6:** Add connection status indicators
- [ ] **TASK 4.7:** Wire up to ConnectionRepository
- [ ] **TASK 4.8:** Test full connection flow

**Files to Edit:**
- `lib/features/connections/presentation/connections_screen.dart`
- `lib/features/connections/presentation/widgets/connection_card.dart` (create)
- `lib/features/connections/presentation/widgets/connection_request_dialog.dart` (create)
- `lib/shared/widgets/profile_modal.dart` (update)

#### Hours 20-24: Context Notes & Polish

- [ ] **TASK 5.1:** Add "Add Note" functionality to connections
- [ ] **TASK 5.2:** Implement context tag chips
- [ ] **TASK 5.3:** Create connection detail view
- [ ] **TASK 5.4:** Add note timeline
- [ ] **TASK 5.5:** Basic error handling throughout app
- [ ] **TASK 5.6:** Loading states for all async operations
- [ ] **TASK 5.7:** Basic UI polish pass

**Files to Edit:**
- `lib/features/connections/presentation/widgets/add_note_dialog.dart` (create)
- `lib/features/connections/presentation/connection_detail_screen.dart` (create)
- All screens (add error handling)

---

### Day 2: Features & Polish (24 hours)

#### Hours 24-28: QR Fallback

- [ ] **TASK 6.1:** Implement QR code generation for profiles
- [ ] **TASK 6.2:** Add QR scan screen
- [ ] **TASK 6.3:** Handle QR → Profile flow
- [ ] **TASK 6.4:** Add QR display in badge screen
- [ ] **TASK 6.5:** Test QR scanning

**Files to Edit:**
- `lib/features/qr/presentation/qr_generator_screen.dart` (create)
- `lib/features/qr/presentation/qr_scanner_screen.dart` (create)
- `lib/shared/widgets/profile_qr_widget.dart` (create)

#### Hours 28-32: Organizer Dashboard

- [ ] **TASK 7.1:** Create analytics repository
- [ ] **TASK 7.2:** Implement dashboard screen layout
- [ ] **TASK 7.3:** Add statistics cards
- [ ] **TASK 7.4:** Create connections chart
- [ ] **TASK 7.5:** Show top tech stack tags
- [ ] **TASK 7.6:** Add export functionality
- [ ] **TASK 7.7:** Test with sample data

**Files to Edit:**
- `lib/features/analytics/data/analytics_repository.dart` (create)
- `lib/features/analytics/presentation/analytics_dashboard_screen.dart`
- `lib/features/analytics/presentation/widgets/stat_card.dart` (create)
- `lib/features/analytics/presentation/widgets/connections_chart.dart` (create)

#### Hours 32-36: Offline Mode

- [ ] **TASK 8.1:** Test offline caching
- [ ] **TASK 8.2:** Add offline indicator
- [ ] **TASK 8.3:** Queue connection requests offline
- [ ] **TASK 8.4:** Implement sync on reconnect
- [ ] **TASK 8.5:** Show cached profiles in scan history
- [ ] **TASK 8.6:** Test offline scenarios

**Files to Edit:**
- `lib/shared/services/offline_service.dart` (enhance)
- `lib/shared/widgets/offline_indicator.dart` (create)
- All screens (add offline support)

#### Hours 36-42: UI/UX Polish

- [ ] **TASK 9.1:** Add Lottie animations for NFC scan
- [ ] **TASK 9.2:** Improve color scheme consistency
- [ ] **TASK 9.3:** Add haptic feedback
- [ ] **TASK 9.4:** Improve button states
- [ ] **TASK 9.5:** Add loading skeletons
- [ ] **TASK 9.6:** Profile card redesign
- [ ] **TASK 9.7:** Smooth page transitions
- [ ] **TASK 9.8:** Empty states for all lists
- [ ] **TASK 9.9:** Success animations
- [ ] **TASK 9.10:** Overall visual consistency pass

**Files to Edit:**
- `lib/core/theme/app_theme.dart`
- All presentation screens
- Create animation files in `assets/animations/`

#### Hours 42-46: Testing & Bug Fixes

- [ ] **TASK 10.1:** End-to-end testing of main flow
- [ ] **TASK 10.2:** Test on multiple devices
- [ ] **TASK 10.3:** Fix any critical bugs
- [ ] **TASK 10.4:** Performance optimization
- [ ] **TASK 10.5:** Memory leak checks
- [ ] **TASK 10.6:** Edge case handling
- [ ] **TASK 10.7:** Form validation improvements
- [ ] **TASK 10.8:** Error message improvements

#### Hours 46-48: Demo Preparation

- [ ] **TASK 11.1:** Create demo data in Firebase
- [ ] **TASK 11.2:** Prepare demo script
- [ ] **TASK 11.3:** Record demo video
- [ ] **TASK 11.4:** Create presentation slides
- [ ] **TASK 11.5:** Practice pitch
- [ ] **TASK 11.6:** Prepare for questions
- [ ] **TASK 11.7:** Final builds (APK/IPA)
- [ ] **TASK 11.8:** Deploy to TestFlight/Play Store (if time)

---

## 🚦 Implementation Priority

### P0 - Critical (Must Have for Demo)
- User authentication
- Event profile creation
- NFC write to badge
- NFC scan badge
- View scanned profile
- Request connection
- Accept/reject connection

### P1 - Important (Should Have)
- Context notes
- Connections list
- Basic analytics
- Error handling
- Loading states

### P2 - Nice to Have (Could Have)
- QR fallback
- Offline mode
- Advanced analytics
- AI recommendations

### P3 - Stretch Goals
- Push notifications
- Export contacts
- Web preview
- Social sharing

---

## 📋 Detailed Task Cards

### TASK 1.2: Implement AuthRepository Integration
**File:** `lib/features/auth/presentation/providers/auth_provider.dart`
**Estimated:** 1 hour

```dart
// Create this file
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/di/injection.dart';
import '../../data/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return getIt<AuthRepository>();
});

final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges;
});

final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authStateProvider).value;
});
```

### TASK 2.4: Build Profile Creation Form
**File:** `lib/features/profile/presentation/create_profile_screen.dart`
**Estimated:** 2-3 hours

**Requirements:**
- Display name input
- Role dropdown
- Bio textarea (max 150 chars)
- Tech stack multi-select
- Links section (GitHub, LinkedIn, etc.)
- Profile picture picker
- Submit button

**Key Widgets to Create:**
- TechStackSelector
- LinkInputSection
- RoleDropdown

### TASK 3.1: Implement NFC Write Screen
**File:** `lib/features/nfc/presentation/nfc_write_screen.dart`
**Estimated:** 2 hours

**Flow:**
1. Show instructions
2. "Write to Badge" button
3. On tap, call NfcService.writeProfileToNFC()
4. Show scanning animation
5. Success/error feedback
6. Navigate back or to scan screen

### TASK 4.1: Build Profile View Modal
**File:** `lib/shared/widgets/profile_modal.dart`
**Estimated:** 2 hours

**UI Elements:**
- Profile picture
- Name, title, company
- Bio
- Tech stack chips
- Links (tappable)
- "Request Connection" button
- Close button

---

## 🎨 Design Assets Needed

### Icons
- ✅ Built-in Material Icons sufficient

### Animations
- [ ] NFC scanning Lottie animation
- [ ] Connection success animation
- [ ] Loading skeleton

### Images
- [ ] App logo/icon
- [ ] Default profile picture
- [ ] Empty state illustrations

---

## 🧪 Testing Checklist

### Before Demo
- [ ] Fresh install works
- [ ] Can create account
- [ ] Can create profile
- [ ] Can write NFC
- [ ] Can scan NFC
- [ ] Can connect
- [ ] Can see analytics
- [ ] Works offline (basic)
- [ ] No crashes on main flow

### Device Testing
- [ ] Android (physical with NFC)
- [ ] iPhone 7+ (physical with NFC)
- [ ] Different screen sizes
- [ ] Light/dark mode

---

## 📦 Pre-Demo Deliverables

1. **Code Repository**
   - Clean, commented code
   - README with setup instructions
   - Git history showing progress

2. **Builds**
   - Android APK
   - iOS TestFlight link (if possible)

3. **Demo Assets**
   - Video walkthrough (2-3 min)
   - Presentation slides
   - Live demo ready

4. **Documentation**
   - Architecture diagram
   - API documentation (basic)
   - User flow diagram

---

## 💡 Pro Tips

1. **Commit often** - After each task
2. **Test incrementally** - Don't wait till end
3. **Use TODO comments** - Mark incomplete features
4. **Keep Firebase Console open** - Monitor data in real-time
5. **Have NFC tags ready** - Test early and often
6. **Prepare for "Plan B"** - QR fallback if NFC issues
7. **Sleep!** - Rest between days for productivity

---

**Start with TASK 1.1 and work sequentially. Good luck! 🚀**
