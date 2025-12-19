import 'package:cloud_firestore/cloud_firestore.dart';

class EventProfileModel {
  final String id;
  final String userId;
  final String eventId;
  final String role; // attendee, speaker, sponsor, hacker, organizer
  final String displayName;
  final String? title;
  final String? company;
  final String bio;
  final List<String> techStack;
  final List<String> interests;
  final Map<String, String> links; // github, linkedin, portfolio, etc.
  final String? pitchText;
  final String? pitchVideoUrl;
  final Map<String, bool> privacySettings;
  final bool isActive;
  final String? profilePictureUrl;
  final DateTime createdAt;

  const EventProfileModel({
    required this.id,
    required this.userId,
    required this.eventId,
    required this.role,
    required this.displayName,
    this.title,
    this.company,
    required this.bio,
    this.techStack = const [],
    this.interests = const [],
    this.links = const {},
    this.pitchText,
    this.pitchVideoUrl,
    this.privacySettings = const {
      'show_email': false,
      'show_phone': false,
      'show_links': true,
    },
    this.isActive = true,
    this.profilePictureUrl,
    required this.createdAt,
  });

  factory EventProfileModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return EventProfileModel(
      id: doc.id,
      userId: data['user_id'] ?? '',
      eventId: data['event_id'] ?? '',
      role: data['role'] ?? 'attendee',
      displayName: data['display_name'] ?? '',
      title: data['title'],
      company: data['company'],
      bio: data['bio'] ?? '',
      techStack: List<String>.from(data['tech_stack'] ?? []),
      interests: List<String>.from(data['interests'] ?? []),
      links: Map<String, String>.from(data['links'] ?? {}),
      pitchText: data['pitch_text'],
      pitchVideoUrl: data['pitch_video_url'],
      privacySettings: Map<String, bool>.from(data['privacy_settings'] ?? {
        'show_email': false,
        'show_phone': false,
        'show_links': true,
      }),
      isActive: data['is_active'] ?? true,
      profilePictureUrl: data['profile_picture_url'],
      createdAt: (data['created_at'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() => {
    'user_id': userId,
    'event_id': eventId,
    'role': role,
    'display_name': displayName,
    'title': title,
    'company': company,
    'bio': bio,
    'tech_stack': techStack,
    'interests': interests,
    'links': links,
    'pitch_text': pitchText,
    'pitch_video_url': pitchVideoUrl,
    'privacy_settings': privacySettings,
    'is_active': isActive,
    'profile_picture_url': profilePictureUrl,
    'created_at': Timestamp.fromDate(createdAt),
  };
}
