import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/events/presentation/event_list_screen.dart';
import '../../features/events/presentation/event_detail_screen.dart';
import '../../features/profile/presentation/create_profile_screen.dart';
import '../../features/profile/presentation/profile_view_screen.dart';
import '../../features/nfc/presentation/nfc_scan_screen.dart';
import '../../features/nfc/presentation/nfc_write_screen.dart';
import '../../features/connections/presentation/connections_screen.dart';
import '../../features/analytics/presentation/analytics_dashboard_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: true,
    routes: [
      // Splash & Auth
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignupScreen(),
      ),
      
      // Events
      GoRoute(
        path: '/events',
        name: 'events',
        builder: (context, state) => const EventListScreen(),
      ),
      GoRoute(
        path: '/events/:eventId',
        name: 'event-detail',
        builder: (context, state) {
          final eventId = state.pathParameters['eventId']!;
          return EventDetailScreen(eventId: eventId);
        },
      ),
      
      // Profile
      GoRoute(
        path: '/events/:eventId/profile/create',
        name: 'create-profile',
        builder: (context, state) {
          final eventId = state.pathParameters['eventId']!;
          return CreateProfileScreen(eventId: eventId);
        },
      ),
      GoRoute(
        path: '/profile/:eventId/:profileId',
        name: 'view-profile',
        builder: (context, state) {
          final eventId = state.pathParameters['eventId']!;
          final profileId = state.pathParameters['profileId']!;
          return ProfileViewScreen(
            eventId: eventId,
            profileId: profileId,
          );
        },
      ),
      
      // NFC
      GoRoute(
        path: '/nfc/scan',
        name: 'nfc-scan',
        builder: (context, state) => const NfcScanScreen(),
      ),
      GoRoute(
        path: '/nfc/write/:eventId/:profileId',
        name: 'nfc-write',
        builder: (context, state) {
          final eventId = state.pathParameters['eventId']!;
          final profileId = state.pathParameters['profileId']!;
          return NfcWriteScreen(
            eventId: eventId,
            profileId: profileId,
          );
        },
      ),
      
      // Connections
      GoRoute(
        path: '/connections',
        name: 'connections',
        builder: (context, state) => const ConnectionsScreen(),
      ),
      GoRoute(
        path: '/events/:eventId/connections',
        name: 'event-connections',
        builder: (context, state) {
          final eventId = state.pathParameters['eventId']!;
          return ConnectionsScreen(eventId: eventId);
        },
      ),
      
      // Analytics (Organizer)
      GoRoute(
        path: '/events/:eventId/analytics',
        name: 'analytics',
        builder: (context, state) {
          final eventId = state.pathParameters['eventId']!;
          return AnalyticsDashboardScreen(eventId: eventId);
        },
      ),
    ],
    
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  );
});
