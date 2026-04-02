import 'package:flutter/material.dart';

class PlayScreen extends StatelessWidget {
  const PlayScreen({super.key});

  // Real game images from API
  static const Map<String, String> gameImages = {
    'Fantasy World': 'https://picsum.photos/seed/game1/300/400',
    'Backpacker': 'https://picsum.photos/seed/game2/300/400',
    'BagMerge': 'https://picsum.photos/seed/game3/300/400',
    'Apocalypse': 'https://picsum.photos/seed/game4/300/400',
    'MonsterMonster': 'https://picsum.photos/seed/game5/300/400',
    'Hammer.io': 'https://picsum.photos/seed/game6/300/400',
    'LuckyTD': 'https://picsum.photos/seed/game7/300/400',
    'Doomsday': 'https://picsum.photos/seed/game8/300/400',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Text('Games', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(width: 20),
            Text('Recently', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 16,
                childAspectRatio: 0.65,
                children: [
                  _buildGameCard(
                    'Fantasy World Lucky King',
                    'RPG · Idle',
                    6.9,
                    gameImages['Fantasy World'] ?? '',
                  ),
                  _buildGameCard(
                    'Backpacker',
                    'Roguelike · Merge',
                    8.7,
                    gameImages['Backpacker'] ?? '',
                  ),
                  _buildGameCard(
                    'BagMerge',
                    'Merge · Roguelike',
                    8.3,
                    gameImages['BagMerge'] ?? '',
                  ),
                  _buildGameCard(
                    'Relax Even in the Apocalypse',
                    'Casual',
                    5.8,
                    gameImages['Apocalypse'] ?? '',
                  ),
                  _buildGameCard(
                    'MonsterMonster',
                    'RPG · Idle',
                    6.8,
                    gameImages['MonsterMonster'] ?? '',
                  ),
                  _buildGameCard(
                    'Hammer.io',
                    'Action · Multiplayer',
                    8.5,
                    gameImages['Hammer.io'] ?? '',
                  ),
                  _buildGameCard(
                    'LuckyTD',
                    'Tower Defense · Roguelike',
                    6.9,
                    gameImages['LuckyTD'] ?? '',
                  ),
                  _buildGameCard(
                    'Doomsday: brave the Mons...',
                    'Card · Anime',
                    7.2,
                    gameImages['Doomsday'] ?? '',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameCard(String title, String category, double rating, String image) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                Image.network(
                  image.isNotEmpty ? image : 'https://picsum.photos/seed/default/300/400',
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: Colors.grey[800],
                      child: const Center(
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[800],
                      child: const Icon(Icons.gamepad, color: Colors.grey, size: 40),
                    );
                  },
                ),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, color: Colors.white, size: 11),
                        const SizedBox(width: 2),
                        Text(
                          rating.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          category,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
