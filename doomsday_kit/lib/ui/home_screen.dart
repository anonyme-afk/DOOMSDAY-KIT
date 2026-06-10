import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:doomsday_kit/ui/status_screen.dart';
import 'package:doomsday_kit/modules/ai_chat/chat_screen.dart';
import 'package:doomsday_kit/modules/kiwix/kiwix_viewer.dart';
import 'package:doomsday_kit/core/ai_service.dart';
import 'package:doomsday_kit/core/storage_service.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final aiService = ref.watch(aiServiceProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('DOOMSDAY KIT'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_applications),
            onPressed: () {
              // Navigate to settings (not fully implemented in scaffold)
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildStatusCard(context, aiService.isReady),
            const SizedBox(height: 24),
            _buildGridMenu(context),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(BuildContext context, bool isAiReady) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const StatusScreen()));
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).colorScheme.primary, width: 2),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'SYSTEM STATUS',
              style: TextStyle(fontSize: 12, letterSpacing: 2, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.circle, size: 12, color: isAiReady ? Colors.green : Colors.amber),
                const SizedBox(width: 8),
                Text(
                  isAiReady ? 'AI MODEL: READY' : 'AI MODEL: MISSING',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.circle, size: 12, color: Colors.green),
                const SizedBox(width: 8),
                const Text(
                  'RESOURCES: 4/9 DOWNLOADED',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'LAST SYNC: 2 HOURS AGO',
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridMenu(BuildContext context) {
    return Expanded(
      child: GridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          _buildMenuTile(
            context,
            'AI ADVISOR',
            Icons.smart_toy,
            () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen())),
          ),
          _buildMenuTile(
            context,
            'WIKIPEDIA',
            Icons.language,
            () => Navigator.push(context, MaterialPageRoute(builder: (_) => const KiwixViewer(resourceId: 'wikipedia_en_simple'))),
          ),
          _buildMenuTile(
            context,
            'SURVIVAL',
            Icons.nature_people,
            () {
              // Navigate to survival guides list
            },
          ),
          _buildMenuTile(
            context,
            'MEDICAL',
            Icons.local_hospital,
            () {
              // Navigate to medical reference
            },
          ),
          _buildMenuTile(
            context,
            'MAPS',
            Icons.map,
            () {
              // Deep link to OsmAnd or open map SVG
            },
          ),
          _buildMenuTile(
            context,
            'SYNC NOW',
            Icons.sync,
            () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const StatusScreen()));
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border.all(color: Colors.white24),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
