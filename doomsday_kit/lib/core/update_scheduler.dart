import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workmanager/workmanager.dart';

final updateSchedulerProvider = Provider((ref) => UpdateScheduler());

const checkUpdateTask = "com.doomsdaykit.checkUpdates";

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    // In background: Check for network, fetch manifest, queue downloads if large update found.
    // Ensure we respect WiFi constraints and Battery > 20%
    print("Background task running: $task");
    return Future.value(true);
  });
}

class UpdateScheduler {
  Future<void> init() async {
    await Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: false,
    );
  }

  void scheduleDailyUpdateCheck() {
    Workmanager().registerPeriodicTask(
      "1",
      checkUpdateTask,
      frequency: const Duration(hours: 24),
      constraints: Constraints(
        networkType: NetworkType.unmetered, // WiFi only
        requiresBatteryNotLow: true,        // Battery > 20%
        requiresDeviceIdle: false,
      ),
    );
  }

  void triggerImmediateCheck() {
    Workmanager().registerOneOffTask(
      "2",
      checkUpdateTask,
      constraints: Constraints(
        networkType: NetworkType.connected,
      )
    );
  }
}
