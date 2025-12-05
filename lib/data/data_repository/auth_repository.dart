import '../models/user.dart';
import '../data_sources/auth_data_source.dart';
import '../models/user.dart';
import '../data_sources/base_data_source.dart';

class TokenStorage {
  String? _token;
  Future<void> saveToken(String token) async => _token = token;
  Future<String?> getToken() async => _token;
}
class AuthDataSource {
  final HttpClient client;

  AuthDataSource(this.client);

  // POST /auth/register
  Future<User> register({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    final response = await client.post(
      '$BASE_URL/auth/register',
      body: {'name': name, 'email': email, 'password': password, 'role': role},
    );
    return User.fromJson(response["user"]);
  }

  // POST /auth/login
  Future<User> login({required String email, required String password}) async {
    final response = await client.post(
      '$BASE_URL/auth/login',
      body: {'email': email, 'password': password},
    );
    return User.fromJson({
      'id': response['user']['id'],
      'name': response['user']['id'],
      'email': response['user']['email'],
      'role': response['user']['role'],
      'token': response['token'],
    });
  }
}
class AuthRepository {
  final AuthDataSource authDataSource;
  final TokenStorage tokenStorage;

  AuthRepository(this.authDataSource, this.tokenStorage);

  Future<User> register({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    final user = await authDataSource.register(
      name: name,
      email: email,
      password: password,
      role: role,
    );
    if (user.token != null) {
      await tokenStorage.saveToken(user.token!);
    }
    return user;
  }

  Future<User> login({required String email, required String password}) async {
    final user = await authDataSource.login(email: email, password: password);
    if (user.token != null) {
      await tokenStorage.saveToken(user.token!);
    }
    return user;
  }

  Future<String?> getAuthToken() => tokenStorage.getToken();
}
