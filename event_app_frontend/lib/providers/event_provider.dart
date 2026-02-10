import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/event.dart';
import '../services/api_service.dart';
import 'auth_provider.dart';

// Events List Provider
final eventsProvider = FutureProvider<List<Event>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  return await apiService.getEvents();
});

// Single Event Provider (by ID)
final eventDetailProvider = FutureProvider.family<Event, int>((ref, id) async {
  final apiService = ref.watch(apiServiceProvider);
  return await apiService.getEventById(id);
});

// Event Actions Notifier
class EventActionsNotifier extends StateNotifier<bool> {
  final ApiService apiService;

  EventActionsNotifier(this.apiService) : super(false);

  // Join Event
  Future<void> joinEvent(int eventId) async {
    state = true; // loading
    try {
      await apiService.joinEvent(eventId);
      state = false;
    } catch (e) {
      state = false;
      rethrow;
    }
  }

  // Leave Event
  Future<void> leaveEvent(int eventId) async {
    state = true; // loading
    try {
      await apiService.leaveEvent(eventId);
      state = false;
    } catch (e) {
      state = false;
      rethrow;
    }
  }

  // Create Event
  Future<Event> createEvent({
    required String title,
    required String description,
    required String location,
    required String dateTime,
    required int maxAttendees,
  }) async {
    state = true;
    try {
      final event = await apiService.createEvent(
        title: title,
        description: description,
        location: location,
        dateTime: dateTime,
        maxAttendees: maxAttendees,
      );
      state = false;
      return event;
    } catch (e) {
      state = false;
      rethrow;
    }
  }
}

final eventActionsProvider = StateNotifierProvider<EventActionsNotifier, bool>((ref) {
  return EventActionsNotifier(ref.watch(apiServiceProvider));
});