import 'package:flutter/material.dart';

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({Key? key}) : super(key: key);

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  late List<Map<String, dynamic>> achievements;

  @override
  void initState() {
    super.initState();
    _initializeAchievements();
  }

  void _initializeAchievements() {
    achievements = [
      {
        'id': '1',
        'title': 'First Steps',
        'description': 'Complete your first lesson',
        'icon': '🚀',
        'unlocked': true,
        'unlockedDate': 'Jan 15, 2024',
        'rarity': 'Common',
      },
      {
        'id': '2',
        'title': 'Quiz Master',
        'description': 'Score 100% on 3 quizzes',
        'icon': '🎯',
        'unlocked': true,
        'unlockedDate': 'Jan 18, 2024',
        'rarity': 'Rare',
      },
      {
        'id': '3',
        'title': '3D Pro',
        'description': 'Complete all 3D modeling lessons',
        'icon': '🎨',
        'unlocked': false,
        'unlockedDate': null,
        'rarity': 'Epic',
      },
      {
        'id': '4',
        'title': 'Consistent Learner',
        'description': 'Learn 7 days in a row',
        'icon': '📚',
        'unlocked': false,
        'unlockedDate': null,
        'rarity': 'Rare',
      },
      {
        'id': '5',
        'title': 'Speed Demon',
        'description': 'Complete a lesson in under 10 minutes',
        'icon': '⚡',
        'unlocked': true,
        'unlockedDate': 'Jan 12, 2024',
        'rarity': 'Common',
      },
      {
        'id': '6',
        'title': 'Knowledge Guardian',
        'description': 'Earn 1000 points',
        'icon': '👑',
        'unlocked': false,
        'unlockedDate': null,
        'rarity': 'Legendary',
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final unlockedCount = achievements.where((a) => a['unlocked']).length;
    final totalCount = achievements.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Achievements'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue[400]!, Colors.purple[400]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Achievement Progress',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$unlockedCount / $totalCount',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const Text(
                            'Unlocked',
                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: unlockedCount / totalCount,
                                minHeight: 8,
                                backgroundColor: Colors.white24,
                                valueColor: AlwaysStoppedAnimation(
                                  Colors.green[300]!,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${(unlockedCount / totalCount * 100).toStringAsFixed(0)}%',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Achievements Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: achievements.length,
              itemBuilder: (context, index) {
                final achievement = achievements[index];
                return _buildAchievementCard(achievement);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementCard(Map<String, dynamic> achievement) {
    final isUnlocked = achievement['unlocked'];
    return Container(
      decoration: BoxDecoration(
        color: isUnlocked ? Colors.white : Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUnlocked ? Colors.blue[300]! : Colors.grey[300]!,
          width: 2,
        ),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isUnlocked ? _getRarityColor(achievement['rarity']) : Colors.grey[300],
                  ),
                  child: Center(
                    child: Text(
                      achievement['icon'],
                      style: const TextStyle(fontSize: 32),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  achievement['title'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  achievement['description'],
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          if (!isUnlocked)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(
                    Icons.lock,
                    color: Colors.white70,
                    size: 28,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _getRarityColor(String rarity) {
    switch (rarity) {
      case 'Common':
        return Colors.grey;
      case 'Rare':
        return Colors.blue;
      case 'Epic':
        return Colors.purple;
      case 'Legendary':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}
