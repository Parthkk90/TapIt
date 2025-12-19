import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String email;
  final String? phoneNumber;
  final String displayName;
  final String? profilePictureUrl;
  final DateTime createdAt;
  final DateTime? lastSeen;

  const UserModel({
    required this.id,
    required this.email,
    this.phoneNumber,
    required this.displayName,
    this.profilePictureUrl,
    required this.createdAt,
    this.lastSeen,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      email: data['email'] ?? '',
      phoneNumber: data['phone_number'],
      displayName: data['display_name'] ?? '',
      profilePictureUrl: data['profile_picture_url'],
      createdAt: (data['created_at'] as Timestamp).toDate(),
      lastSeen: data['last_seen'] != null 
          ? (data['last_seen'] as Timestamp).toDate() 
          : null,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'email': email,
    'phone_number': phoneNumber,
    'display_name': displayName,
    'profile_picture_url': profilePictureUrl,
    'created_at': Timestamp.fromDate(createdAt),
    'last_seen': lastSeen != null ? Timestamp.fromDate(lastSeen!) : null,
  };

  UserModel copyWith({
    String? id,
    String? email,
    String? phoneNumber,
    String? displayName,
    String? profilePictureUrl,
    DateTime? createdAt,
    DateTime? lastSeen,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      displayName: displayName ?? this.displayName,
      profilePictureUrl: profilePictureUrl ?? this.profilePictureUrl,
      createdAt: createdAt ?? this.createdAt,
      lastSeen: lastSeen ?? this.lastSeen,
    );
  }
}
