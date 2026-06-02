import 'package:flutter/material.dart';

import 'login_page.dart';
import 'register_page.dart';

class OnboardingPage
    extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding:
        const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.task,
              size: 100,
            ),

            const SizedBox(height: 24),

            const Text(
              'Manage Your Tasks Easily',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const LoginPage(),
                    ),
                  );
                },
                child:
                const Text("Login"),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const RegisterPage(),
                    ),
                  );
                },
                child:
                const Text("Register"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}