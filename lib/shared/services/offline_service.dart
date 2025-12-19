import 'package:hive/hive.dart';
import '../models/event_profile_model.dart';
import '../models/connection_model.dart';

class OfflineService {
  late Box<Map> _profileBox;
  late Box<Map> _connectionBox;

  Future<void> init() async {
    _profileBox = await Hive.openBox<Map>('cached_profiles');
    _connectionBox = await Hive.openBox<Map>('pending_connections');
  }

  // Cache profile for offline viewing
  Future<void> cacheProfile(EventProfileModel profile) async {
    try {
      final profileData = profile.toFirestore();
      await _profileBox.put(profile.id, profileData);
      
      // Keep only last 10 profiles
      if (_profileBox.length > 10) {
        final oldestKey = _profileBox.keys.first;
        await _profileBox.delete(oldestKey);
      }
    } catch (e) {
      print('Failed to cache profile: $e');
    }
  }

  // Get cached profile
  EventProfileModel? getCachedProfile(String profileId) {
    try {
      final data = _profileBox.get(profileId);
      if (data != null) {
        // TODO: Convert back to EventProfileModel
        // This is a simplified version
        return null;
      }
      return null;
    } catch (e) {
      print('Failed to get cached profile: $e');
      return null;
    }
  }

  // Get all cached profiles
  List<String> getCachedProfileIds() {
    try {
      return _profileBox.keys.cast<String>().toList();
    } catch (e) {
      return [];
    }
  }

  // Queue connection request when offline
  Future<void> queueConnectionRequest(Map<String, dynamic> connectionData) async {
    try {
      final id = DateTime.now().millisecondsSinceEpoch.toString();
      await _connectionBox.put(id, connectionData);
    } catch (e) {
      print('Failed to queue connection: $e');
    }
  }

  // Get pending connection requests
  List<Map<String, dynamic>> getPendingConnections() {
    try {
      return _connectionBox.values.cast<Map<String, dynamic>>().toList();
    } catch (e) {
      return [];
    }
  }

  // Remove synced connection from queue
  Future<void> removeQueuedConnection(String id) async {
    try {
      await _connectionBox.delete(id);
    } catch (e) {
      print('Failed to remove queued connection: $e');
    }
  }

  // Clear all cached data
  Future<void> clearCache() async {
    try {
      await _profileBox.clear();
      await _connectionBox.clear();
    } catch (e) {
      print('Failed to clear cache: $e');
    }
  }

  // Check if there are pending syncs
  bool hasPendingSyncs() {
    return _connectionBox.isNotEmpty;
  }
}
