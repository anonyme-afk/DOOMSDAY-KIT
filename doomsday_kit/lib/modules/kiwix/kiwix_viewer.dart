import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Note: In a real implementation this would bind directly with kiwix-lib via FFI.
// For the UI component, we mock the viewer loading an internal server or webview.

class KiwixViewer extends ConsumerWidget {
  final String resourceId;

  const KiwixViewer({Key? key, required this.resourceId}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(resourceId.toUpperCase()),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.menu_book, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('Kiwix ZIM Reader Native Binding Placeholder'),
            Text('Reads .zim file from offline storage securely.', style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
