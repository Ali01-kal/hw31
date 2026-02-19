abstract class ApiClient {
  Future<String> fetchUserName();
}


class RealApiClient implements ApiClient{
  const RealApiClient();
  Future<String> fetchUserName() async{
    await Future.delayed(const Duration(seconds: 2));
    return "Dias (Real)";
  }
}

class MockApiClient implements ApiClient{
  const MockApiClient();

  Future<String> fetchUserName() async{
    await Future.delayed(const Duration(milliseconds: 200));
    return "Beka (Mock)";
  }
}