import 'package:hw_lesson30_getit/data/api/api_client.dart';

abstract class UserRepository {
  Future<String> getUserName();
}

class UserRepositoryImpl implements UserRepository{
  const UserRepositoryImpl(this.apiClient);
  final ApiClient apiClient;
  
  @override
  Future<String> getUserName() => apiClient.fetchUserName();
}