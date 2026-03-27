import 'package:get_it/get_it.dart';
import 'package:network_manager/network_manager.dart';

import '../data/services/fake_store_api_service.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<AppNetworkClient>(
    () => AppDioNetworkClient(
      baseUrl: 'https://fakestoreapi.com',
      isDebug: true,
    ),
  );

  getIt.registerLazySingleton<FakeStoreApiService>(
    () => FakeStoreApiService(getIt<AppNetworkClient>()),
  );
}
