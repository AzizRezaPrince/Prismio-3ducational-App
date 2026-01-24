import 'package:flutter/material.dart';

class EventDetailScreen extends StatefulWidget {
  const EventDetailScreen({required this.id, Key? key}) : super(key: key);

  final String id;

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  bool _isRegistered = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Banner
            Container(
              width: double.infinity,
              height: 200,
              color: Colors.blue[100],
              child: Center(
                child: Icon(
                  Icons.event,
                  size: 80,
                  color: Colors.blue[300],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  const Text(
                    'Live 3D Modeling Masterclass',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Event Info
                  _buildEventInfoRow(
                    Icons.calendar_today,
                    'March 15, 2024',
                  ),
                  const SizedBox(height: 12),
                  _buildEventInfoRow(
                    Icons.schedule,
                    '2:00 PM - 4:00 PM',
                  ),
                  const SizedBox(height: 12),
                  _buildEventInfoRow(
                    Icons.location_on,
                    'Online (Zoom)',
                  ),
                  const SizedBox(height: 12),
                  _buildEventInfoRow(
                    Icons.person,
                    'Instructor: Prof. John Doe',
                  ),
                  const SizedBox(height: 24),
                  // Attendees
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange[100],
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          '156 registered',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Description
                  const Text(
                    'About This Event',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Join us for an intensive 2-hour masterclass on 3D modeling where we will cover advanced techniques and best practices. Learn directly from industry experts.',
                    style: TextStyle(
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // What to Expect
                  const Text(
                    'What to Expect',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildExpectItem('Live demonstration of advanced techniques'),
                  _buildExpectItem('Q&A session with the instructor'),
                  _buildExpectItem('Resources and project files'),
                  _buildExpectItem('Certificate of attendance'),
                  const SizedBox(height: 24),
                  // Register Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _isRegistered = !_isRegistered;
                        });
                      },
                      icon: Icon(_isRegistered
                          ? Icons.check
                          : Icons.app_registration),
                      label: Text(
                        _isRegistered
                            ? 'Registered'
                            : 'Register for Event',
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.blue),
        const SizedBox(width: 12),
        Text(
          text,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildExpectItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.only(top: 8),
            decoration: const BoxDecoration(
              color: Colors.blue,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
