import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../shared/models/connection_model.dart';

class ConnectionRepository {
  final FirebaseFirestore _firestore;

  ConnectionRepository(this._firestore);

  // Request a connection
  Future<String> requestConnection({
    required String eventId,
    required String recipientId,
    String? contextNote,
    String? locationMet,
    List<String>? tags,
  }) async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) throw 'User not authenticated';

      final connection = ConnectionModel(
        id: '', // Will be set by Firestore
        eventId: eventId,
        requesterId: currentUser.uid,
        recipientId: recipientId,
        status: 'pending',
        contextNote: contextNote,
        locationMet: locationMet,
        tags: tags ?? [],
        requestedAt: DateTime.now(),
      );

      final docRef = await _firestore
          .collection('connections')
          .add(connection.toFirestore());

      // TODO: Send push notification to recipient
      
      return docRef.id;
    } catch (e) {
      throw 'Failed to request connection: $e';
    }
  }

  // Accept connection
  Future<void> acceptConnection(String connectionId) async {
    try {
      await _firestore.collection('connections').doc(connectionId).update({
        'status': 'accepted',
        'responded_at': FieldValue.serverTimestamp(),
      });

      // TODO: Send notification to requester
    } catch (e) {
      throw 'Failed to accept connection: $e';
    }
  }

  // Reject connection
  Future<void> rejectConnection(String connectionId) async {
    try {
      await _firestore.collection('connections').doc(connectionId).update({
        'status': 'rejected',
        'responded_at': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw 'Failed to reject connection: $e';
    }
  }

  // Add note to connection
  Future<void> addNoteToConnection(String connectionId, String note) async {
    try {
      await _firestore.collection('connections').doc(connectionId).update({
        'context_note': note,
      });
    } catch (e) {
      throw 'Failed to add note: $e';
    }
  }

  // Get my connections for an event
  Stream<List<ConnectionModel>> getMyConnections(String eventId) {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) {
      return Stream.value([]);
    }

    return _firestore
        .collection('connections')
        .where('event_id', isEqualTo: eventId)
        .where('status', isEqualTo: 'accepted')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ConnectionModel.fromFirestore(doc))
            .where((conn) =>
                conn.requesterId == userId || conn.recipientId == userId)
            .toList());
  }

  // Get pending connection requests (received)
  Stream<List<ConnectionModel>> getPendingRequests() {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) {
      return Stream.value([]);
    }

    return _firestore
        .collection('connections')
        .where('recipient_id', isEqualTo: userId)
        .where('status', isEqualTo: 'pending')
        .orderBy('requested_at', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ConnectionModel.fromFirestore(doc))
            .toList());
  }

  // Get sent connection requests
  Stream<List<ConnectionModel>> getSentRequests(String eventId) {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) {
      return Stream.value([]);
    }

    return _firestore
        .collection('connections')
        .where('event_id', isEqualTo: eventId)
        .where('requester_id', isEqualTo: userId)
        .where('status', isEqualTo: 'pending')
        .orderBy('requested_at', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ConnectionModel.fromFirestore(doc))
            .toList());
  }

  // Check if connection exists between two users
  Future<bool> connectionExists(String eventId, String otherUserId) async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) return false;

      final snapshot = await _firestore
          .collection('connections')
          .where('event_id', isEqualTo: eventId)
          .get();

      return snapshot.docs.any((doc) {
        final conn = ConnectionModel.fromFirestore(doc);
        return (conn.requesterId == userId && conn.recipientId == otherUserId) ||
            (conn.recipientId == userId && conn.requesterId == otherUserId);
      });
    } catch (e) {
      return false;
    }
  }

  // Get connection statistics for event
  Future<Map<String, int>> getConnectionStats(String eventId) async {
    try {
      final snapshot = await _firestore
          .collection('connections')
          .where('event_id', isEqualTo: eventId)
          .get();

      final connections = snapshot.docs
          .map((doc) => ConnectionModel.fromFirestore(doc))
          .toList();

      return {
        'total': connections.length,
        'accepted': connections.where((c) => c.status == 'accepted').length,
        'pending': connections.where((c) => c.status == 'pending').length,
        'rejected': connections.where((c) => c.status == 'rejected').length,
      };
    } catch (e) {
      throw 'Failed to get connection stats: $e';
    }
  }
}
