import 'package:cloud_firestore/cloud_firestore.dart';
import '../../shared/models/event_model.dart';

class EventRepository {
  final FirebaseFirestore _firestore;

  EventRepository(this._firestore);

  // Get all active events
  Stream<List<EventModel>> getActiveEvents() {
    return _firestore
        .collection('events')
        .where('status', isEqualTo: 'active')
        .orderBy('start_date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => EventModel.fromFirestore(doc))
            .toList());
  }

  // Get event by ID
  Future<EventModel?> getEventById(String eventId) async {
    try {
      final doc = await _firestore.collection('events').doc(eventId).get();
      if (doc.exists) {
        return EventModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw 'Failed to get event: $e';
    }
  }

  // Get event by slug
  Future<EventModel?> getEventBySlug(String slug) async {
    try {
      final snapshot = await _firestore
          .collection('events')
          .where('slug', isEqualTo: slug)
          .limit(1)
          .get();
      
      if (snapshot.docs.isNotEmpty) {
        return EventModel.fromFirestore(snapshot.docs.first);
      }
      return null;
    } catch (e) {
      throw 'Failed to get event: $e';
    }
  }

  // Create new event (organizer only)
  Future<String> createEvent(EventModel event) async {
    try {
      final docRef = await _firestore
          .collection('events')
          .add(event.toFirestore());
      return docRef.id;
    } catch (e) {
      throw 'Failed to create event: $e';
    }
  }

  // Update event
  Future<void> updateEvent(String eventId, Map<String, dynamic> updates) async {
    try {
      await _firestore.collection('events').doc(eventId).update(updates);
    } catch (e) {
      throw 'Failed to update event: $e';
    }
  }

  // Search events
  Stream<List<EventModel>> searchEvents(String query) {
    return _firestore
        .collection('events')
        .where('status', isEqualTo: 'active')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => EventModel.fromFirestore(doc))
            .where((event) =>
                event.name.toLowerCase().contains(query.toLowerCase()) ||
                event.location.toLowerCase().contains(query.toLowerCase()))
            .toList());
  }
}
