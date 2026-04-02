import 'package:flutter/material.dart';

class InstalledGamesScreen extends StatelessWidget {
  const InstalledGamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Text('Installed', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(width: 12),
            Text('Updates', style: TextStyle(color: Colors.grey)),
            SizedBox(width: 12),
            Text('Pre-registered', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Text('Play Time', style: TextStyle(fontSize: 14)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text('Off', style: TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Text('Default', style: TextStyle(fontSize: 14)),
                    const SizedBox(width: 8),
                    const Icon(Icons.check_circle, color: Colors.green, size: 18),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                _buildInstalledGame(
                  'PUBG Mobile',
                  'KR',
                  'https://via.placeholder.com/80',
                  'Viewed 01/20/26',
                  hasUpdate: false,
                ),
                _buildInstalledGame(
                  'Mobile Legends: Bang Bang',
                  'Global',
                  'https://via.placeholder.com/80',
                  'No records',
                  hasUpdate: true,
                ),
                _buildInstalledGame(
                  'PUBG MOBILE',
                  'Global',
                  'https://via.placeholder.com/80',
                  'No records',
                  hasUpdate: false,
                ),
                _buildInstalledGame(
                  'Memory game',
                  'Global',
                  'https://via.placeholder.com/80',
                  'No records',
                  hasUpdate: false,
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.grey[900],
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.download, color: Colors.green),
            const SizedBox(height: 4),
            Text(
              'Downloads',
              style: TextStyle(fontSize: 10, color: Colors.grey[400]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInstalledGame(String title, String region, String icon, String subtitle, {required bool hasUpdate}) {
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(icon, width: 60, height: 60, fit: BoxFit.cover),
      ),
      title: Row(
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          if (region.isNotEmpty) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(region, style: const TextStyle(fontSize: 10)),
            ),
          ],
        ],
      ),
      subtitle: Text(subtitle, style: TextStyle(color: Colors.grey[600])),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasUpdate) ...[
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.green,
                side: const BorderSide(color: Colors.green),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: const Text('Update'),
            ),
            const SizedBox(width: 8),
          ],
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.green,
              side: const BorderSide(color: Colors.green),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: const Text('Play'),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
