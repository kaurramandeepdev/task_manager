import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_provider.dart';
import '../providers/auth_state.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() =>
      _RegisterPageState();
}

class _RegisterPageState
    extends ConsumerState<RegisterPage> {
  final nameController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authProvider);

    ref.listen<AuthState>(
      authProvider,
          (previous, next) {
        if (next.isSuccess) {
          nameController.clear();
          emailController.clear();
          passwordController.clear();
          ScaffoldMessenger.of(context)
              .showSnackBar(
            const SnackBar(
              content:
              Text("Registration Success"),
            ),
          );
        }

        if (next.error != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(
            SnackBar(
              content: Text(next.error!),
            ),
          );
        }
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
      ),
      body: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration:
              const InputDecoration(
                labelText: "Name",
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: emailController,
              decoration:
              const InputDecoration(
                labelText: "Email",
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller:
              passwordController,
              obscureText: true,
              decoration:
              const InputDecoration(
                labelText: "Password",
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                state.isLoading
                    ? null
                    : () {
                  ref.read(authProvider.notifier,).register(
                    name: nameController.text,
                    email: emailController.text,
                    password: passwordController.text,
                  );
                },
                child: state.isLoading
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(),)
                    : const Text('Register',),
              ),
            ),
          ],
        ),
      ),
    );
  }
}