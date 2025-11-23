import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/logo.png',
            width: 240,
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: () => context.push('/activities'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade700,
              padding: const EdgeInsets.symmetric(
                  horizontal: 40, vertical: 15),
            ),
            child: const Text(
              '시작하기',
              style: TextStyle(fontSize: 18),
            ),
          )
        ],
      ),
    );
  }
}
