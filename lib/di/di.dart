import 'package:get_it/get_it.dart';
import 'package:hw_lesson30_getit/domain/useCases/get_user_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/env.dart';
import '../data/api/api_client.dart';
import '../data/repository/user_repository.dart';


final getIt = GetIt.instance;

Future<void> setupDependencies(AppEnv env) async {
  // 1) Async dependency: SharedPreferences (runApp дейін)
  final prefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(prefs);

  // 2) ApiClient: env бойынша
  getIt.registerLazySingleton<ApiClient>(() {
    switch (env) {
      case AppEnv.real:
        return RealApiClient();
      case AppEnv.mock:
        return MockApiClient();
    }
  });

  // 3) Repository
  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(getIt<ApiClient>()),
  );

  // 4) UseCase
  getIt.registerFactory<GetUserUsecase>(
    () => GetUserUsecase(getIt<UserRepository>()),
  );
}

Future<void> resetDi() async {
  await getIt.reset();
}
