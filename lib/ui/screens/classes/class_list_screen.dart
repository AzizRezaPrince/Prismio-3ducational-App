import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../router/routes.dart';

class ClassListScreen extends StatefulWidget {
  const ClassListScreen({Key? key}) : super(key: key);

  @override
  State<ClassListScreen> createState() => _ClassListScreenState();
}

class _ClassListScreenState extends State<ClassListScreen> {
  late List<Map<String, dynamic>> classes;

  @override
  void initState() {
    super.initState();
    _initializeClasses();
  }

  void _initializeClasses() {
    classes = [
      {
        'id': '1',
        'name': '3D Modeling Basics',
        'instructor': 'Prof. John Doe',
        'members': 45,
        'schedule': 'Mon, Wed, Fri 10:00 AM',
        'status': 'Enrolled',
        'color': Colors.blue,
      },
      {
        'id': '2',
        'name': 'Advanced Rendering',
        'instructor': 'Prof. Jane Smith',
        'members': 32,
        'schedule': 'Tue, Thu 2:00 PM',
        'status': 'Enrolled',
        'color': Colors.purple,
      },
      {
        'id': '3',
        'name': 'Game Asset Creation',
        'instructor': 'Prof. Mike Johnson',
        'members': 28,
        'schedule': 'Daily 6:00 PM',
        'status': 'Available',
        'color': Colors.green,
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Classes'),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: classes.length,
        itemBuilder: (context, index) {
          final cls = classes[index];
          return _buildClassCard(context, cls);
        },
      ),
    );
  }

  Widget _buildClassCard(BuildContext context, Map<String, dynamic> cls) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          context.push(AppRoutes.classDetail(cls['id']));
        },
        child: Column(
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: cls['color'],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.school,
                  size: 48,
                  color: Colors.white.withOpacity(0.7),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              cls['name'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'by ${cls['instructor']}',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: cls['status'] == 'Enrolled'
                              ? Colors.green.withOpacity(0.2)
                              : Colors.orange.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          cls['status'],
                          style: TextStyle(
                            fontSize: 11,
                            color: cls['status'] == 'Enrolled'
                                ? Colors.green
                                : Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.group, size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            '${cls['members']} members',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.schedule, size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            cls['schedule'],
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
