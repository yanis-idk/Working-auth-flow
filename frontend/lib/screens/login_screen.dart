import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/auth_provider.dart';

class LoginScreen extends ConsumerWidget {
  final usernameCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: usernameCtrl, decoration: InputDecoration(labelText: 'Username')),
            TextField(controller: passwordCtrl, obscureText: true, decoration: InputDecoration(labelText: 'Password')),
            SizedBox(height: 16),
            if (auth.error != null) Text(auth.error!, style: TextStyle(color: Colors.red)),
            SizedBox(height: 16),
            auth.isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () async {
                      final success = await ref.read(authProvider.notifier).login(usernameCtrl.text, passwordCtrl.text);
                      if (success && context.mounted) context.go('/welcome');
                    },
                    child: Text('Login'),
                  ),
            TextButton(
              onPressed: () => context.go('/register'),
              child: Text("Don't have an account? Register"),
            ),
          ],
        ),
      ),
    );
  }
}