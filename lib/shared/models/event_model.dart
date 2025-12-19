import 'package:cloud_firestore/cloud_firestore.dart';

class EventModel {
  final String id;
  final String name;
  final String slug;
  final String description;
  final DateTime startDate;
  final DateTime endDate;
  final String location;
  final String organizerId;
  final bool nfcEnabled;
  final bool qrEnabled;
  final String status; // active, ended, archived
  final String? bannerImageUrl;
  final DateTime createdAt;

  const EventModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.location,
    required this.organizerId,
    this.nfcEnabled = true,
    this.qrEnabled = true,
    this.status = 'active',
    this.bannerImageUrl,
    required this.createdAt,
  });

  factory EventModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return EventModel(
      id: doc.id,
      name: data['name'] ?? '',
      slug: data['slug'] ?? '',
      description: data['description'] ?? '',
      startDate: (data['start_date'] as Timestamp).toDate(),
      endDate: (data['end_date'] as Timestamp).toDate(),
      location: data['location'] ?? '',
      organizerId: data['organizer_id'] ?? '',
      nfcEnabled: data['nfc_enabled'] ?? true,
      qrEnabled: data['qr_enabled'] ?? true,
      status: data['status'] ?? 'active',
      bannerImageUrl: data['banner_image_url'],
      createdAt: (data['created_at'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() => {
    'name': name,
    'slug': slug,
    'description': description,
    'start_date': Timestamp.fromDate(startDate),
    'end_date': Timestamp.fromDate(endDate),
    'location': location,
    'organizer_id': organizerId,
    'nfc_enabled': nfcEnabled,
    'qr_enabled': qrEnabled,
    'status': status,
    'banner_image_url': bannerImageUrl,
    'created_at': Timestamp.fromDate(createdAt),
  };
}
