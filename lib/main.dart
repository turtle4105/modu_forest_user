import 'package:flutter/material.dart';
import 'app_router.dart';

void main() {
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
