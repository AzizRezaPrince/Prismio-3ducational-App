import 'package:flutter/material.dart';

class AnnouncementsScreen extends StatefulWidget {
  const AnnouncementsScreen({Key? key}) : super(key: key);

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  late List<Map<String, dynamic>> announcements;

  @override
  void initState() {
    super.initState();
    _initializeAnnouncements();
  }

  void _initializeAnnouncements() {
    announcements = [
      {
        'id': '1',
        'title': 'New 3D Modeling Course Released',
        'content': 'We are excited to announce the launch of our new comprehensive 3D modeling course with interactive lessons.',
        'date': 'Mar 12, 2024',
        'type': 'Important',
        'read': false,
      },
      {
        'id': '2',
        'title': 'Maintenance Scheduled',
        'content': 'Platform maintenance will occur on March 15, 2024 from 2:00 AM to 4:00 AM EST.',
        'date': 'Mar 10, 2024',
        'type': 'Maintenance',
        'read': false,
      },
      {
        'id': '3',
        'title': 'Achievement System Update',
        'content': 'We\'ve updated our achievement system with new badges and rewards.',
        'date': 'Mar 8, 2024',
        'type': 'Update',
        'read': true,
      },
      {
        'id': '4',
        'title': 'Community Challenge - March 2024',
        'content': 'Join our March community challenge and compete with other learners for exciting prizes!',
        'date': 'Mar 5, 2024',
        'type': 'Challenge',
        'read': true,
      },
      {
        'id': '5',
        'title': 'New Feature: Offline Mode',
        'content': 'Download lessons and access them offline. Perfect for learning on the go!',
        'date': 'Mar 1, 2024',
        'type': 'Feature',
        'read': true,
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = announcements.where((a) => !a['read']).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Announcements'),
        elevation: 0,
        actions: [
          if (unreadCount > 0)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    unreadCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: announcements.length,
        itemBuilder: (context, index) {
          final announcement = announcements[index];
          return _buildAnnouncementCard(announcement, index);
        },
      ),
    );
  }

  Widget _buildAnnouncementCard(
    Map<String, dynamic> announcement,
    int index,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: announcement['read'] ? Colors.white : Colors.blue[50],
      child: InkWell(
        onTap: () {
          setState(() {
            announcements[index]['read'] = true;
          });
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      announcement['title'],
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: announcement['read']
                            ? Colors.black
                            : Colors.blue[700],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (!announcement['read'])
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                announcement['content'],
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[700],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getTypeColor(announcement['type']),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          announcement['type'],
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    announcement['date'],
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'Important':
        return Colors.red;
      case 'Maintenance':
        return Colors.orange;
      case 'Update':
        return Colors.blue;
      case 'Challenge':
        return Colors.purple;
      case 'Feature':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
