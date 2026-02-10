import 'package:event_app/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/event.dart';
import 'auth_screen.dart';
import 'create_event_screen.dart';
import 'event_detail_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  List<Event>? _events;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      print('🔵 Loading events...');
      final events = await _apiService.getEvents();
      print('✅ Loaded ${events.length} events');

      setState(() {
        _events = events;
        _isLoading = false;
      });
    } catch (e) {
      print('❌ Error loading events: $e');
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _logout() async {
    await _apiService.logout();
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AuthScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Events',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 28,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(Icons.person_rounded, color: Colors.blue.shade700),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(Icons.logout_rounded, color: Colors.red.shade700),
              onPressed: _logout,
            ),
          ),
        ],
      ),
      body: _isLoading
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.shade100,
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation(Colors.blue.shade600),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Loading events...',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      )
          : _error != null
          ? Center(
        child: Container(
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.error_outline_rounded,
                  size: 60,
                  color: Colors.red.shade600,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Oops!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _loadEvents,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Try Again'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
              ),
            ],
          ),
        ),
      )
          : _events == null || _events!.isEmpty
          ? Center(
        child: Container(
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.all(40),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.blue.shade50,
                      Colors.purple.shade50,
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.event_available_rounded,
                  size: 80,
                  color: Colors.blue.shade600,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'No Events Yet',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade900,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Be the first to create an event\nand bring people together!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade400, Colors.purple.shade400],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add_circle_outline,
                          color: Colors.blue.shade600),
                      const SizedBox(width: 8),
                      Text(
                        'Tap the button below to start',
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      )
          : RefreshIndicator(
        onRefresh: _loadEvents,
        color: Colors.blue.shade600,
        child: ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: _events!.length,
          itemBuilder: (context, index) {
            final event = _events![index];
            return EventCard(event: event);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateEventScreen()),
          );
          if (result == true) {
            _loadEvents();
          }
        },
        icon: const Icon(Icons.add_rounded, size: 24),
        label: const Text(
          'Create Event',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}

// Event Card Widget
  class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
  final dateTime = DateTime.parse(event.dateTime);
  final formattedDate = '${dateTime.day}/${dateTime.month}/${dateTime.year}';
  final formattedTime = '${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  final attendancePercentage = event.attendeesCount / event.maxAttendees;
  final isAlmostFull = attendancePercentage >= 0.8;
  final spotsLeft = event.maxAttendees - event.attendeesCount;

  return Container(
  margin: const EdgeInsets.only(bottom: 24),
  decoration: BoxDecoration(
  borderRadius: BorderRadius.circular(24),
  gradient: LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
  Colors.white,
  Colors.grey.shade50,
  ],
  ),
  boxShadow: [
  BoxShadow(
  color: event.isFull
  ? Colors.red.shade100.withOpacity(0.3)
      : isAlmostFull
  ? Colors.orange.shade100.withOpacity(0.3)
      : Colors.blue.shade100.withOpacity(0.3),
  blurRadius: 24,
  offset: const Offset(0, 8),
  spreadRadius: -4,
  ),
  BoxShadow(
  color: Colors.black.withOpacity(0.03),
  blurRadius: 12,
  offset: const Offset(0, 2),
  ),
  ],
  ),
  child: Material(
  color: Colors.transparent,
  child: InkWell(
  onTap: () {
  Navigator.push(
  context,
  MaterialPageRoute(
  builder: (_) => EventDetailScreen(eventId: event.id),
  ),
  );
  },
  borderRadius: BorderRadius.circular(24),
  child: Container(
  decoration: BoxDecoration(
  borderRadius: BorderRadius.circular(24),
  border: Border.all(
  color: event.isFull
  ? Colors.red.shade200
      : isAlmostFull
  ? Colors.orange.shade200
      : Colors.blue.shade100,
  width: 2,
  ),
  ),
  child: Column(
  children: [
  // Header with gradient and pattern
  Container(
  padding: const EdgeInsets.all(24),
  decoration: BoxDecoration(
  gradient: LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: event.isFull
  ? [Colors.red.shade50, Colors.red.shade100, Colors.red.shade50]
      : isAlmostFull
  ? [Colors.orange.shade50, Colors.orange.shade100, Colors.orange.shade50]
      : [Colors.blue.shade50, Colors.blue.shade100, Colors.purple.shade50],
  ),
  borderRadius: const BorderRadius.only(
  topLeft: Radius.circular(22),
  topRight: Radius.circular(22),
  ),
  ),
  child: Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  Expanded(
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  Text(
  event.title,
  style: TextStyle(
  fontSize: 26,
  fontWeight: FontWeight.bold,
  height: 1.2,
  color: Colors.grey.shade900,
  letterSpacing: -0.5,
  ),
  ),
  const SizedBox(height: 8),
  Row(
  children: [
  Icon(
  Icons.location_on,
  size: 16,
  color: Colors.grey.shade600,
  ),
  const SizedBox(width: 4),
  Expanded(
  child: Text(
  event.location,
  style: TextStyle(
  fontSize: 14,
  color: Colors.grey.shade600,
  fontWeight: FontWeight.w500,
  ),
  ),
  ),
  ],
  ),
  ],
  ),
  ),
  const SizedBox(width: 16),
  if (event.isFull)
  _buildStatusBadge(
  'FULL',
  Colors.red.shade700,
  Colors.white,
  Colors.red.shade400,
  Icons.block_rounded,
  )
  else if (isAlmostFull)
  _buildStatusBadge(
  '$spotsLeft LEFT',
  Colors.orange.shade800,
  Colors.white,
  Colors.orange.shade400,
  Icons.local_fire_department_rounded,
  ),
  ],
  ),
  ),

  // Content
  Padding(
  padding: const EdgeInsets.all(24),
  child: Column(
  children: [
  // Date & Time Card
  Container(
  padding: const EdgeInsets.all(18),
  decoration: BoxDecoration(
  gradient: LinearGradient(
  colors: [Colors.purple.shade50, Colors.purple.shade100],
  ),
  borderRadius: BorderRadius.circular(16),
  border: Border.all(color: Colors.purple.shade200, width: 1.5),
  ),
  child: Row(
  children: [
  Container(
  padding: const EdgeInsets.all(12),
  decoration: BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(12),
  boxShadow: [
  BoxShadow(
  color: Colors.purple.shade200.withOpacity(0.5),
  blurRadius: 8,
  offset: const Offset(0, 2),
  ),
  ],
  ),
  child: Icon(
  Icons.calendar_month_rounded,
  size: 28,
  color: Colors.purple.shade700,
  ),
  ),
  const SizedBox(width: 16),
  Expanded(
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  Text(
  formattedDate,
  style: TextStyle(
  fontSize: 17,
  fontWeight: FontWeight.bold,
  color: Colors.grey.shade900,
  ),
  ),
  const SizedBox(height: 2),
  Row(
  children: [
  Icon(
  Icons.access_time_rounded,
  size: 14,
  color: Colors.grey.shade600,
  ),
  const SizedBox(width: 4),
  Text(
  formattedTime,
  style: TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w500,
  color: Colors.grey.shade600,
  ),
  ),
  ],
  ),
  ],
  ),
  ),
  ],
  ),
  ),

  const SizedBox(height: 16),

  // Description
  Container(
  padding: const EdgeInsets.all(18),
  decoration: BoxDecoration(
  color: Colors.grey.shade50,
  borderRadius: BorderRadius.circular(16),
  border: Border.all(color: Colors.grey.shade200),
  ),
  child: Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  Container(
  padding: const EdgeInsets.all(8),
  decoration: BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(8),
  ),
  child: Icon(
  Icons.description_rounded,
  size: 18,
  color: Colors.grey.shade700,
  ),
  ),
  const SizedBox(width: 12),
  Expanded(
  child: Text(
  event.description,
  maxLines: 3,
  overflow: TextOverflow.ellipsis,
  style: TextStyle(
  fontSize: 14,
  height: 1.6,
  color: Colors.grey.shade700,
  ),
  ),
  ),
  ],
  ),
  ),

  const SizedBox(height: 16),

  // Attendance section with enhanced design
  Container(
  padding: const EdgeInsets.all(20),
  decoration: BoxDecoration(
  gradient: LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: isAlmostFull
  ? [Colors.orange.shade50, Colors.orange.shade100, Colors.orange.shade50]
      : [Colors.blue.shade50, Colors.blue.shade100, Colors.cyan.shade50],
  ),
  borderRadius: BorderRadius.circular(18),
  border: Border.all(
  color: isAlmostFull ? Colors.orange.shade300 : Colors.blue.shade300,
  width: 1.5,
  ),
  boxShadow: [
  BoxShadow(
  color: (isAlmostFull
  ? Colors.orange.shade200
      : Colors.blue.shade200).withOpacity(0.5),
  blurRadius: 12,
  offset: const Offset(0, 4),
  ),
  ],
  ),
  child: Column(
  children: [
  Row(
  children: [
  Container(
  padding: const EdgeInsets.all(12),
  decoration: BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(14),
  boxShadow: [
  BoxShadow(
  color: Colors.black.withOpacity(0.08),
  blurRadius: 10,
  offset: const Offset(0, 3),
  ),
  ],
  ),
  child: Icon(
  Icons.groups_rounded,
  size: 26,
  color: isAlmostFull
  ? Colors.orange.shade700
      : Colors.blue.shade700,
  ),
  ),
  const SizedBox(width: 16),
  Expanded(
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  Text(
  'Attendance',
  style: TextStyle(
  fontSize: 12,
  fontWeight: FontWeight.w600,
  color: Colors.grey.shade600,
  letterSpacing: 1,
  textBaseline: TextBaseline.alphabetic,
  ),
  ),
  const SizedBox(height: 4),
  Text(
  '${event.attendeesCount} of ${event.maxAttendees}',
  style: TextStyle(
  fontWeight: FontWeight.bold,
  fontSize: 18,
  color: Colors.grey.shade900,
  ),
  ),
  ],
  ),
  ),
  Container(
  padding: const EdgeInsets.symmetric(
  horizontal: 16,
  vertical: 10,
  ),
  decoration: BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(12),
  boxShadow: [
  BoxShadow(
  color: Colors.black.withOpacity(0.08),
  blurRadius: 10,
  offset: const Offset(0, 3),
  ),
  ],
  ),
  child: Text(
  '${(attendancePercentage * 100).toInt()}%',
  style: TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
  color: isAlmostFull
  ? Colors.orange.shade800
      : Colors.blue.shade800,
  ),
  ),
  ),
  ],
  ),
  const SizedBox(height: 16),
  Container(
  height: 12,
  decoration: BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(10),
  boxShadow: [
  BoxShadow(
  color: Colors.black.withOpacity(0.05),
  blurRadius: 4,
  offset: const Offset(0, 2),
  ),
  ],
  ),
  child: ClipRRect(
  borderRadius: BorderRadius.circular(10),
  child: Stack(
  children: [
  FractionallySizedBox(
  widthFactor: attendancePercentage,
  child: Container(
  decoration: BoxDecoration(
  gradient: LinearGradient(
  colors: isAlmostFull
  ? [Colors.orange.shade400, Colors.orange.shade600, Colors.orange.shade700]
      : [Colors.blue.shade400, Colors.blue.shade600, Colors.cyan.shade600],
  ),
  boxShadow: [
  BoxShadow(
  color: (isAlmostFull
  ? Colors.orange.shade400
      : Colors.blue.shade400)
      .withOpacity(0.6),
  blurRadius: 12,
  offset: const Offset(0, 2),
  ),
  ],
  ),
  ),
  ),
  ],
  ),
  ),
  ),
  ],
  ),
  ),
  ],
  ),
  ),
  ],
  ),
  ),
  ),
  ),
  );
  }

  Widget _buildStatusBadge(
  String text,
  Color textColor,
  Color backgroundColor,
  Color borderColor,
  IconData icon,
  ) {
  return Container(
  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
  decoration: BoxDecoration(
  color: backgroundColor,
  borderRadius: BorderRadius.circular(12),
  border: Border.all(color: borderColor, width: 2),
  boxShadow: [
  BoxShadow(
  color: textColor.withOpacity(0.2),
  blurRadius: 12,
  offset: const Offset(0, 4),
  ),
  ],
  ),
  child: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
  Icon(icon, size: 16, color: textColor),
  const SizedBox(width: 6),
  Text(
  text,
  style: TextStyle(
  color: textColor,
  fontWeight: FontWeight.bold,
  fontSize: 12,
  letterSpacing: 1,
  ),
  ),
  ],
  ),
  );
  }
  }