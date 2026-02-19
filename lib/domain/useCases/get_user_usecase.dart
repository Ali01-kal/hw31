import 'package:hw_lesson30_getit/data/repository/user_repository.dart';

class GetUserUsecase {
  const GetUserUsecase(this.repository);
  final UserRepository repository;

  Future<String> call() => repository.getUserName();
}