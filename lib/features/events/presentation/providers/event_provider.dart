import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/di/injection.dart';
import '../../../shared/models/event_model.dart';
import '../data/event_repository.dart';

// Event Repository Provider
final eventRepositoryProvider = Provider<EventRepository>((ref) {
  return getIt<EventRepository>();
});

// Active Events Stream Provider
final activeEventsProvider = StreamProvider<List<EventModel>>((ref) {
  return ref.watch(eventRepositoryProvider).getActiveEvents();
});

// Single Event Provider
final eventByIdProvider = FutureProvider.family<EventModel?, String>((ref, eventId) {
  return ref.watch(eventRepositoryProvider).getEventById(eventId);
});

// Search Events Provider
final searchQueryProvider = StateProvider<String>((ref) => '');

final searchEventsProvider = StreamProvider<List<EventModel>>((ref) {
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) {
    return ref.watch(eventRepositoryProvider).getActiveEvents();
  }
  return ref.watch(eventRepositoryProvider).searchEvents(query);
});
