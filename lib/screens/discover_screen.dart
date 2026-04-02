import 'package:flutter/material.dart';
import 'inbox_screen.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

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
    'SILT': 'https://picsum.photos/seed/game9/300/400',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          decoration: InputDecoration(
            hintText: 'Jujutsu Kaisen Phantom Parade',
            prefixIcon: const Icon(Icons.search, color: Colors.grey),
            filled: true,
            fillColor: Colors.grey[900],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const InboxScreen()),
                  );
                },
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  _buildTab('Discover', isActive: true),
                  const SizedBox(width: 12),
                  _buildTab('Top charts'),
                  const SizedBox(width: 12),
                  _buildTab('Calendar'),
                  const SizedBox(width: 12),
                  _buildTab('Gamelist'),
                ],
              ),
            ),
            // Categories
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCategoryChip('For you', isActive: true),
                    const SizedBox(width: 8),
                    _buildCategoryChip("Editors' choice"),
                    const SizedBox(width: 8),
                    _buildCategoryChip('Arcade'),
                    const SizedBox(width: 8),
                    _buildCategoryChip('Strategy'),
                    const SizedBox(width: 8),
                    _buildCategoryChip('Casual'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Game of the Day
            _buildGameOfTheDay(context),
            const SizedBox(height: 20),
            // Games Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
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

  Widget _buildTab(String text, {bool isActive = false}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 16,
        fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        color: isActive ? Colors.white : Colors.grey,
        decoration: isActive ? TextDecoration.underline : null,
        decorationColor: Colors.green,
        decorationThickness: 3,
      ),
    );
  }

  Widget _buildCategoryChip(String label, {bool isActive = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? Colors.white : Colors.grey[900],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.black : Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildGameOfTheDay(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Image.network(
              gameImages['SILT'] ?? '',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: Colors.grey[800],
                  child: const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[800],
                  child: const Icon(Icons.gamepad, color: Colors.grey, size: 60),
                );
              },
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.9),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Game of the Day',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'SILT',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Dive into a surreal ocean abyss in an atmospheric puzzle-adventure!',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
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
