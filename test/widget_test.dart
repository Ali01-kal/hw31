import 'package:flutter_test/flutter_test.dart';
import 'package:hw_lesson30_getit/data/api/api_client.dart';
import 'package:hw_lesson30_getit/data/repository/user_repository.dart';
import 'package:hw_lesson30_getit/di/di.dart';
import 'package:hw_lesson30_getit/domain/useCases/get_user_usecase.dart';


class TestApiClient implements ApiClient {
  @override
  Future<String> fetchUserName() async => "TEST_USER";
}

void main() {
  setUp(() async {
    await resetDi();
    getIt.registerLazySingleton<ApiClient>(() => TestApiClient());
    getIt.registerLazySingleton<UserRepository>(
      () => UserRepositoryImpl(getIt<ApiClient>()),
    );
    getIt.registerFactory<GetUserUsecase>(
      () => GetUserUsecase(getIt<UserRepository>()),
    );
  });

  test("UseCase returns TEST_USER", () async {
    final useCase = getIt<GetUserUsecase>();

    final result = await useCase();

    expect(result, "TEST_USER");
  });
}
