import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user.dart';
import '../services/api_service.dart';

// API Service Provider (single instance)
final apiServiceProvider = Provider((ref) => ApiService());

// Auth State Provider
class AuthNotifier extends StateNotifier<AsyncValue<User?>> {
  final ApiService apiService;

  AuthNotifier(this.apiService) : super(const AsyncValue.data(null));

  // Login
  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final response = await apiService.login(email, password);
      final user = User.fromJson(response['user']); // Assuming API returns user object
      state = AsyncValue.data(user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  // Register
  Future<void> register(String name, String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final response = await apiService.register(name, email, password);
      final user = User.fromJson(response['user']);
      state = AsyncValue.data(user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  // Logout
  Future<void> logout() async {
    await apiService.logout();
    state = const AsyncValue.data(null);
  }

  // Check if logged in
  Future<void> checkAuthStatus() async {
    final isLoggedIn = await apiService.isLoggedIn();
    if (!isLoggedIn) {
      state = const AsyncValue.data(null);
    }
  }
}

// Auth Provider
final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((ref) {
  return AuthNotifier(ref.watch(apiServiceProvider));
});