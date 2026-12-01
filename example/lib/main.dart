// PT Chitra Paratama - Workshop AI Mobile Live Detector

import 'package:app_links/app_links.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ultralytics_yolo_example/presentation/screens/camera_inference_screen.dart';
import 'package:ultralytics_yolo_example/presentation/screens/single_image_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AppLinks();
  runApp(const ChitraRepairAIApp());
}

class ChitraRepairAIApp extends StatelessWidget {
  const ChitraRepairAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chitra Repair AI',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B1120),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF06B6D4), // Cyan
          secondary: Color(0xFF3B82F6), // Blue
          surface: Color(0xFF0F172A), // Slate 900
          error: Color(0xFFEF4444), // Red
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const CameraInferenceScreen(),
        '/single': (_) => const SingleImageScreen(),
      },
    );
  }
}

