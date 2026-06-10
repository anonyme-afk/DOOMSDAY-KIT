import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:doomsday_kit/ui/theme.dart';
import 'package:doomsday_kit/ui/home_screen.dart';
import 'package:doomsday_kit/core/update_scheduler.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Register background tasks
  final scheduler = UpdateScheduler();
  await scheduler.init();
  scheduler.scheduleDailyUpdateCheck();

  runApp(
    const ProviderScope(
      child: DoomsdayKitApp(),
    ),
  );
}

class DoomsdayKitApp extends StatelessWidget {
  const DoomsdayKitApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DOOMSDAY KIT',
      theme: buildDoomsdayTheme(),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
