import 'package:cloud_firestore/cloud_firestore.dart';

class ConnectionModel {
  final String id;
  final String eventId;
  final String requesterId;
  final String recipientId;
  final String status; // pending, accepted, rejected
  final String? contextNote;
  final String? locationMet;
  final List<String> tags;
  final DateTime requestedAt;
  final DateTime? respondedAt;

  const ConnectionModel({
    required this.id,
    required this.eventId,
    required this.requesterId,
    required this.recipientId,
    required this.status,
    this.contextNote,
    this.locationMet,
    this.tags = const [],
    required this.requestedAt,
    this.respondedAt,
  });

  factory ConnectionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ConnectionModel(
      id: doc.id,
      eventId: data['event_id'] ?? '',
      requesterId: data['requester_id'] ?? '',
      recipientId: data['recipient_id'] ?? '',
      status: data['status'] ?? 'pending',
      contextNote: data['context_note'],
      locationMet: data['location_met'],
      tags: List<String>.from(data['tags'] ?? []),
      requestedAt: (data['requested_at'] as Timestamp).toDate(),
      respondedAt: data['responded_at'] != null
          ? (data['responded_at'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'event_id': eventId,
    'requester_id': requesterId,
    'recipient_id': recipientId,
    'status': status,
    'context_note': contextNote,
    'location_met': locationMet,
    'tags': tags,
    'requested_at': Timestamp.fromDate(requestedAt),
    'responded_at': respondedAt != null ? Timestamp.fromDate(respondedAt!) : null,
  };

  ConnectionModel copyWith({
    String? status,
    String? contextNote,
    DateTime? respondedAt,
  }) {
    return ConnectionModel(
      id: id,
      eventId: eventId,
      requesterId: requesterId,
      recipientId: recipientId,
      status: status ?? this.status,
      contextNote: contextNote ?? this.contextNote,
      locationMet: locationMet,
      tags: tags,
      requestedAt: requestedAt,
      respondedAt: respondedAt ?? this.respondedAt,
    );
  }
}
