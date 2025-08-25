import 'package:get_it/get_it.dart';
import '../services/firebase_auth_service.dart';
import '../services/firebase_storage_service.dart';
import '../services/firestore_service.dart';
import '../../features/data/services/ailab_service.dart';
import '../../features/data/repositories/tryon_repository_impl.dart';
import '../../features/domain/repositories/tryon_repository.dart';
import '../../features/domain/usecases/generate_hairstyle.dart';

final getIt = GetIt.instance;

void setupDI() {
  // Firebase servisleri
  getIt.registerLazySingleton(() => FirebaseAuthService());
  getIt.registerLazySingleton(() => FirebaseStorageService());
  getIt.registerLazySingleton(() => FirestoreService());

  // AI Lab servisi
  getIt.registerLazySingleton(() => AILabService());

  // Repository ve Use Case'ler
  getIt.registerLazySingleton<TryOnRepository>(
    () => TryOnRepositoryImpl(getIt()),
  );
  getIt.registerFactory(() => GenerateHairstyle(getIt()));
}
