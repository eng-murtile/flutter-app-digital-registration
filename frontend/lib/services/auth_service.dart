import 'package:shared_preferences/shared_preferences.dart';
import 'api_service.dart';
import '../models/user_model.dart';

class AuthService {
  static Future<User> register(String fullName, String email, String password) async {
    final response = await ApiService.post('/auth/register', {
      'full_name': fullName,
      'email': email,
      'password': password,
    });
    // Assuming backend returns { message: "...", userId: 123 }
    // We might want to auto-login or just return success
    return User(id: response['userId'], fullName: fullName, email: email, role: 'user');
  }

  static Future<User> login(String email, String password) async {
    final response = await ApiService.post('/auth/login', {
      'email': email,
      'password': password,
    });
    
    // response: { token: "...", user: { ... } }
    final token = response['token'];
    final user = User.fromJson(response['user']);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
    await prefs.setString('user_id', user.id.toString());
    await prefs.setString('user_role', user.role);

    return user;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey('token');
  }
}
