import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../router/routes.dart';

class DiscussionListScreen extends StatefulWidget {
  const DiscussionListScreen({Key? key}) : super(key: key);

  @override
  State<DiscussionListScreen> createState() => _DiscussionListScreenState();
}

class _DiscussionListScreenState extends State<DiscussionListScreen> {
  late List<Map<String, dynamic>> discussions;
  String _sortBy = 'recent';

  @override
  void initState() {
    super.initState();
    _initializeDiscussions();
  }

  void _initializeDiscussions() {
    discussions = [
      {
        'id': '1',
        'title': 'Best practices for 3D model optimization',
        'author': 'Sarah Williams',
        'replies': 12,
        'views': 156,
        'likes': 34,
        'timestamp': '2 hours ago',
        'pinned': true,
      },
      {
        'id': '2',
        'title': 'Need help with lighting setup',
        'author': 'Mike Chen',
        'replies': 8,
        'views': 89,
        'likes': 12,
        'timestamp': '5 hours ago',
        'pinned': false,
      },
      {
        'id': '3',
        'title': 'Sharing my latest 3D project',
        'author': 'Alex Johnson',
        'replies': 24,
        'views': 340,
        'likes': 67,
        'timestamp': '1 day ago',
        'pinned': false,
      },
      {
        'id': '4',
        'title': 'Discussion on texture quality vs performance',
        'author': 'Emma Davis',
        'replies': 16,
        'views': 201,
        'likes': 45,
        'timestamp': '2 days ago',
        'pinned': false,
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discussions'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // Create new discussion
            },
          ),
        ],
      ),
      body: _buildDiscussionsList(),
    );
  }

  Widget _buildDiscussionsList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: discussions.length,
      itemBuilder: (context, index) {
        final discussion = discussions[index];
        return _buildDiscussionCard(context, discussion);
      },
    );
  }

  Widget _buildDiscussionCard(
    BuildContext context,
    Map<String, dynamic> discussion,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          context.push(AppRoutes.discussionDetail(discussion['id']));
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
                      discussion['title'],
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (discussion['pinned'])
                    const Icon(
                      Icons.push_pin,
                      color: Colors.orange,
                      size: 18,
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'by ${discussion['author']}',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.message, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        '${discussion['replies']} replies',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                      const SizedBox(width: 12),
                      Icon(Icons.visibility, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        '${discussion['views']} views',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.favorite, size: 16, color: Colors.red),
                      const SizedBox(width: 4),
                      Text(
                        discussion['likes'].toString(),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                discussion['timestamp'],
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
