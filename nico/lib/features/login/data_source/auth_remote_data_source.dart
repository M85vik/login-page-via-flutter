import 'package:nico/features/login/network/auth_api_service.dart';

class AuthRemoteDataSource {
  final AuthApiService apiService;

  AuthRemoteDataSource(this.apiService);

  Future<bool> login(String username, String password) {
    return apiService.login(username, password);
    
  }
}
