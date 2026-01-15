import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';

import 'slides/slides.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // window_manager
  await windowManager.ensureInitialized();

  const windowOptions = WindowOptions(
    size: Size(1920, 1080),
    minimumSize: Size(1280, 720),
    center: true,
    title: 'Presentacion2',
  );

  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.maximize();
    await windowManager.focus();
  });

  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Slides(),
    );
  }
}
