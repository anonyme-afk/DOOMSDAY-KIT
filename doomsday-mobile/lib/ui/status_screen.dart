import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:doomsday_kit/core/manifest_service.dart';
import 'package:doomsday_kit/core/download_service.dart';
import 'package:doomsday_kit/models/resource_model.dart';
import 'package:doomsday_kit/models/download_state.dart';

class StatusScreen extends ConsumerStatefulWidget {
  const StatusScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<StatusScreen> createState() => _StatusScreenState();
}

class _StatusScreenState extends ConsumerState<StatusScreen> {
  List<ResourceModel> _manifestResources = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadManifest();
  }

  Future<void> _loadManifest() async {
    final manifest = await ref.read(manifestServiceProvider).fetchManifest();
    if (manifest != null && mounted) {
      setState(() {
        _manifestResources = manifest.resources;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DATA MGMT')),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: _manifestResources.length,
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final res = _manifestResources[index];
              return _ResourceTile(resource: res);
            },
          ),
    );
  }
}

class _ResourceTile extends ConsumerWidget {
  final ResourceModel resource;

  const _ResourceTile({Key? key, required this.resource}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final downloadService = ref.watch(downloadServiceProvider);
    
    return StreamBuilder<DownloadState>(
      stream: downloadService.getDownloadStream(resource.id),
      builder: (context, snapshot) {
        final state = snapshot.data ?? DownloadState(resourceId: resource.id);
        
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(resource.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    _buildStatusIcon(state.status),
                  ],
                ),
                const SizedBox(height: 8),
                Text('${resource.sizeMb} MB | v${resource.version}'),
                const SizedBox(height: 12),
                if (state.status == DownloadStatus.downloading)
                  LinearProgressIndicator(value: state.progress),
                if (state.status != DownloadStatus.downloading && state.status != DownloadStatus.completed)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.primary),
                      onPressed: resource.url != null ? () {
                        downloadService.queueDownload(resource.id, resource.url!, resource.sha256);
                      } : null,
                      child: const Text('DOWNLOAD'),
                    ),
                  )
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildStatusIcon(DownloadStatus status) {
    switch (status) {
      case DownloadStatus.completed:
        return const Icon(Icons.check_circle, color: Colors.green);
      case DownloadStatus.downloading:
        return const Icon(Icons.downloading, color: Colors.amber);
      case DownloadStatus.failed:
        return const Icon(Icons.error, color: Colors.red);
      default:
        return const Icon(Icons.cloud_download_outlined);
    }
  }
}
