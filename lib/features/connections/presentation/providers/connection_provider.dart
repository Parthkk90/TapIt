import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/di/injection.dart';
import '../../../shared/models/connection_model.dart';
import '../data/connection_repository.dart';

final connectionRepositoryProvider = Provider<ConnectionRepository>((ref) {
  return getIt<ConnectionRepository>();
});

// Get connections for an event
final myConnectionsProvider = StreamProvider.family<List<ConnectionModel>, String>((ref, eventId) {
  return ref.watch(connectionRepositoryProvider).getMyConnections(eventId);
});

// Get pending requests
final pendingRequestsProvider = StreamProvider.family<List<ConnectionModel>, String>((ref, eventId) {
  return ref.watch(connectionRepositoryProvider).getPendingRequests(eventId);
});

// Request connection action
class ConnectionActions {
  final ConnectionRepository _repository;
  
  ConnectionActions(this._repository);
  
  Future<void> requestConnection({
    required String eventId,
    required String recipientId,
    String? contextNote,
    String? locationMet,
    List<String>? tags,
  }) async {
    await _repository.requestConnection(
      eventId: eventId,
      recipientId: recipientId,
      contextNote: contextNote,
      locationMet: locationMet,
      tags: tags,
    );
  }
  
  Future<void> acceptConnection(String connectionId) async {
    await _repository.acceptConnection(connectionId);
  }
  
  Future<void> rejectConnection(String connectionId) async {
    await _repository.rejectConnection(connectionId);
  }
  
  Future<void> addNote(String connectionId, String note) async {
    await _repository.addNoteToConnection(connectionId, note);
  }
}

final connectionActionsProvider = Provider<ConnectionActions>((ref) {
  return ConnectionActions(ref.watch(connectionRepositoryProvider));
});
