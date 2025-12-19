import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';
import '../../shared/models/event_profile_model.dart';

class ProfileRepository {
  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;

  ProfileRepository(this._firestore, this._storage);

  // Create event profile
  Future<String> createEventProfile(EventProfileModel profile) async {
    try {
      final docRef = await _firestore
          .collection('event_profiles')
          .add(profile.toFirestore());
      return docRef.id;
    } catch (e) {
      throw 'Failed to create profile: $e';
    }
  }

  // Get event profile by ID
  Future<EventProfileModel?> getEventProfile(
    String eventId,
    String profileId,
  ) async {
    try {
      final doc = await _firestore
          .collection('event_profiles')
          .doc(profileId)
          .get();
      
      if (doc.exists) {
        return EventProfileModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw 'Failed to get profile: $e';
    }
  }

  // Get user's profile for specific event
  Future<EventProfileModel?> getUserEventProfile(
    String userId,
    String eventId,
  ) async {
    try {
      final snapshot = await _firestore
          .collection('event_profiles')
          .where('user_id', isEqualTo: userId)
          .where('event_id', isEqualTo: eventId)
          .where('is_active', isEqualTo: true)
          .limit(1)
          .get();
      
      if (snapshot.docs.isNotEmpty) {
        return EventProfileModel.fromFirestore(snapshot.docs.first);
      }
      return null;
    } catch (e) {
      throw 'Failed to get user profile: $e';
    }
  }

  // Get all profiles for an event
  Stream<List<EventProfileModel>> getEventProfiles(String eventId) {
    return _firestore
        .collection('event_profiles')
        .where('event_id', isEqualTo: eventId)
        .where('is_active', isEqualTo: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => EventProfileModel.fromFirestore(doc))
            .toList());
  }

  // Update event profile
  Future<void> updateEventProfile(
    String profileId,
    Map<String, dynamic> updates,
  ) async {
    try {
      await _firestore
          .collection('event_profiles')
          .doc(profileId)
          .update(updates);
    } catch (e) {
      throw 'Failed to update profile: $e';
    }
  }

  // Upload profile picture
  Future<String> uploadProfilePicture(
    String userId,
    String eventId,
    File imageFile,
  ) async {
    try {
      final ref = _storage.ref().child(
          'profile_pictures/$userId/$eventId/${DateTime.now().millisecondsSinceEpoch}.jpg');
      
      await ref.putFile(imageFile);
      final downloadUrl = await ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      throw 'Failed to upload image: $e';
    }
  }

  // Search profiles by tech stack or interests
  Future<List<EventProfileModel>> searchProfiles({
    required String eventId,
    String? techStack,
    String? interest,
  }) async {
    try {
      Query query = _firestore
          .collection('event_profiles')
          .where('event_id', isEqualTo: eventId)
          .where('is_active', isEqualTo: true);

      if (techStack != null) {
        query = query.where('tech_stack', arrayContains: techStack);
      }

      if (interest != null) {
        query = query.where('interests', arrayContains: interest);
      }

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => EventProfileModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw 'Failed to search profiles: $e';
    }
  }

  // Deactivate profile
  Future<void> deactivateProfile(String profileId) async {
    try {
      await _firestore.collection('event_profiles').doc(profileId).update({
        'is_active': false,
      });
    } catch (e) {
      throw 'Failed to deactivate profile: $e';
    }
  }
}
