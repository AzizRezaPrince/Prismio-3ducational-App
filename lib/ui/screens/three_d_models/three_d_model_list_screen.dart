import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../router/routes.dart';

class ThreeDModelListScreen extends StatefulWidget {
  const ThreeDModelListScreen({Key? key}) : super(key: key);

  @override
  State<ThreeDModelListScreen> createState() => _ThreeDModelListScreenState();
}

class _ThreeDModelListScreenState extends State<ThreeDModelListScreen> {
  late List<Map<String, dynamic>> models;
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _initializeModels();
  }

  void _initializeModels() {
    models = [
      {
        'id': '1',
        'title': 'Stylized House',
        'category': 'Architecture',
        'author': 'John Doe',
        'downloads': 234,
        'rating': 4.8,
      },
      {
        'id': '2',
        'title': 'Sci-Fi Robot',
        'category': 'Character',
        'author': 'Jane Smith',
        'downloads': 567,
        'rating': 4.9,
      },
      {
        'id': '3',
        'title': 'Ancient Vase',
        'category': 'Artifacts',
        'author': 'Mike Johnson',
        'downloads': 123,
        'rating': 4.6,
      },
      {
        'id': '4',
        'title': 'Modern Car',
        'category': 'Vehicles',
        'author': 'Sarah Williams',
        'downloads': 890,
        'rating': 4.7,
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('3D Models'),
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildCategoryFilter(),
          Expanded(
            child: _buildModelsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    final categories = ['All', 'Architecture', 'Character', 'Artifacts', 'Vehicles'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: categories.map((category) {
          final isSelected = _selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedCategory = category;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildModelsList() {
    final filteredModels = _selectedCategory == 'All'
        ? models
        : models
            .where((model) => model['category'] == _selectedCategory)
            .toList();

    if (filteredModels.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cube, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text(
              'No models found',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85,
      ),
      itemCount: filteredModels.length,
      itemBuilder: (context, index) {
        final model = filteredModels[index];
        return _buildModelCard(context, model);
      },
    );
  }

  Widget _buildModelCard(
    BuildContext context,
    Map<String, dynamic> model,
  ) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          context.push(AppRoutes.threeDModelDetail(model['id']));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.cube,
                  size: 48,
                  color: Colors.grey[400],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model['title'],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      model['category'],
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.star, size: 14, color: Colors.orange),
                            const SizedBox(width: 2),
                            Text(
                              model['rating'].toString(),
                              style: const TextStyle(fontSize: 11),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.download, size: 12, color: Colors.grey[600]),
                            const SizedBox(width: 2),
                            Text(
                              '${model['downloads']}',
                              style: TextStyle(
                                fontSize: 11,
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
            ),
          ],
        ),
      ),
    );
  }
}
