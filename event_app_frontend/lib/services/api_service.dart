import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/event.dart';
import '../models/user.dart';
import '../models/profile.dart';

class ApiService {
  static const String baseUrl = 'http://192.168.0.104:8000/api'; // CHANGE THIS

  final Dio _dio = Dio();
  User? currentUser;
  ApiService() {
    _dio.options.baseUrl = baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 30); // Increased!
    _dio.options.receiveTimeout = const Duration(seconds: 30); // Increased!
    _dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    Future<User> getCurrentUser() async{
      try{
        final response = await _dio.get('/user');
        currentUser = User.fromJson(response.data);
        return currentUser!;
      } catch (e) {
        throw Exception('Failed to load user: $e');
      }
    }


    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('token');

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          return handler.next(options);
        },
      ),
    );
  }

  // ==================== AUTH ====================

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _dio.post('/login', data: {
        'email': email,
        'password': password,
      });

      if (response.data['token'] != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', response.data['token']);
      }

      return response.data;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    try {
      final response = await _dio.post('/register', data: {
        'name': name,
        'email': email,
        'password': password,
      });

      if (response.data['token'] != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', response.data['token']);
      }

      return response.data;
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token') != null;
  }

  // ==================== EVENTS ====================

  Future<List<Event>> getEvents() async {
    try {
      final response = await _dio.get('/events');
      final List<dynamic> data = response.data;
      return data.map((json) => Event.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load events: $e');
    }
  }

  Future<Event> getEventById(int id) async {
    try {
      final response = await _dio.get('/events/$id');
      return Event.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to load event: $e');
    }
  }

  Future<Event> createEvent({
    required String title,
    required String description,
    required String location,
    required String dateTime,
    required int maxAttendees,
  }) async {
    try {
      final response = await _dio.post('/events', data: {
        'title': title,
        'description': description,
        'location': location,
        'date_time': dateTime,
        'max_attendees': maxAttendees,
      });
      return Event.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create event: $e');
    }
  }

  Future<void> joinEvent(int eventId) async {
    try {
      await _dio.post('/events/$eventId/join');
    } on DioException catch (e) {
      if (e.response?.statusCode == 409) {
        throw Exception('Already joined this event');
      } else if (e.response?.statusCode == 403) {
        throw Exception('Event is full');
      }
      throw Exception('Failed to join event: $e');
    }
  }

  Future<void> leaveEvent(int eventId) async {
    try {
      await _dio.post('/events/$eventId/leave');
    } on DioException catch (e) {
      if (e.response?.statusCode == 409) {
        throw Exception('Not joined in this event');
      }
      throw Exception('Failed to leave event: $e');
    }
  }
  Future<Profile> getProfile() async{
    try{
      final response = await _dio.get('/profile');
      return Profile.fromJson(response.data);
  }
  catch(e){
      throw Exception('Failed to load profile: $e');
    }
  }
  Future<void> updateProfile({required String name,required String email, String? password}) async {
  try{
    final data ={'name': name, 'email': email,};
    if (password != null && password.trim().isNotEmpty) {
      data['password'] = password.trim();
    }

    await _dio.put('/profile', data: data);
  } catch (e) {
    throw Exception('Failed to update profile: $e');
  }
  }
  }
