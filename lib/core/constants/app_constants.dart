class AppConstants {
  // App Info
  static const String appName = 'Tapit';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Event-native networking made simple';
  
  // API & URLs
  static const String baseUrl = 'https://tapit.app';
  static const String apiUrl = 'https://api.tapit.app';
  static const String webPreviewUrl = 'https://tapit.app/p';
  
  // Storage Keys
  static const String userKey = 'user_data';
  static const String tokenKey = 'auth_token';
  static const String onboardingKey = 'onboarding_complete';
  static const String cachedProfilesKey = 'cached_profiles';
  
  // Hive Boxes
  static const String userBoxName = 'users';
  static const String profileBoxName = 'profiles';
  static const String connectionBoxName = 'connections';
  
  // Limits
  static const int maxCachedProfiles = 10;
  static const int maxBioLength = 150;
  static const int maxNoteLength = 200;
  static const int maxTechStackTags = 10;
  
  // NFC
  static const String nfcTypeIdentifier = 'tapit_profile';
  static const Duration nfcScanTimeout = Duration(seconds: 30);
  
  // Roles
  static const List<String> eventRoles = [
    'Attendee',
    'Speaker',
    'Sponsor',
    'Hacker',
    'Organizer',
  ];
  
  // Tech Stack Options
  static const List<String> popularTechStack = [
    'Flutter',
    'React',
    'Node.js',
    'Python',
    'Java',
    'Kotlin',
    'Swift',
    'Go',
    'Rust',
    'TypeScript',
    'JavaScript',
    'Firebase',
    'AWS',
    'Azure',
    'Docker',
    'Kubernetes',
    'MongoDB',
    'PostgreSQL',
    'Redis',
    'GraphQL',
    'REST API',
    'Machine Learning',
    'AI',
    'Blockchain',
    'Web3',
  ];
  
  // Connection Tags
  static const List<String> contextTags = [
    'Workshop',
    'Speaker Session',
    'Networking',
    'Lunch',
    'After Party',
    'Hackathon Team',
    'Mentor',
    'Investor',
    'Hiring',
    'Co-founder',
    'Collaboration',
  ];
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration connectionTimeout = Duration(seconds: 10);
}
