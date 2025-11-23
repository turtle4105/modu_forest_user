import 'package:flutter/material.dart';
import 'app_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://xfmandxlxazibcxhcofz.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InhmbWFuZHhseGF6aWJjeGhjb2Z6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE0NzAyNDIsImV4cCI6MjA3NzA0NjI0Mn0.8WW-0_ziGt8sXZ8m5BUTLo5C2rii5Ah7pM4Uu2tLtHg',
  );

  runApp(const ModuForestApp());
}

class ModuForestApp extends StatelessWidget {
  const ModuForestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '모두의 숲',
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
        scaffoldBackgroundColor: Colors.white, // 기본 배경 흰색
      ),
    );
  }
}
