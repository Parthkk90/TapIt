import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../../features/auth/data/auth_repository.dart';
import '../../features/events/data/event_repository.dart';
import '../../features/profile/data/profile_repository.dart';
import '../../features/connections/data/connection_repository.dart';
import '../../features/nfc/data/nfc_service.dart';
import '../../shared/services/offline_service.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Firebase Instances
  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  getIt.registerLazySingleton<FirebaseStorage>(() => FirebaseStorage.instance);
  
  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(getIt<FirebaseAuth>(), getIt<FirebaseFirestore>()),
  );
  
  getIt.registerLazySingleton<EventRepository>(
    () => EventRepository(getIt<FirebaseFirestore>()),
  );
  
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepository(getIt<FirebaseFirestore>(), getIt<FirebaseStorage>()),
  );
  
  getIt.registerLazySingleton<ConnectionRepository>(
    () => ConnectionRepository(getIt<FirebaseFirestore>()),
  );
  
  // Services
  getIt.registerLazySingleton<NfcService>(() => NfcService());
  
  getIt.registerLazySingleton<OfflineService>(() => OfflineService());
  await getIt<OfflineService>().init();
}
