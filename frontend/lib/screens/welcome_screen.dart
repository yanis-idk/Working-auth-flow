import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/auth_provider.dart';
import '../services/auth_api.dart';

class WelcomeScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  final _api = AuthApi();
  String? confirmedUsername;
  String? error;

  @override
  void initState() {
    super.initState();
    fetchMe();
  }
Future<void> fetchMe() async {
  try {
    final username = await _api.fetchMe();
    setState(() => confirmedUsername = username);
  } catch (e) {
    print('REAL ME ERROR: $e'); // temporary
    if (e is DioException) {
      print('Response data: ${e.response?.data}');
      print('Status code: ${e.response?.statusCode}');
    }
    setState(() => error = 'Could not verify session');
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Welcome')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (confirmedUsername != null)
              Text('Welcome, $confirmedUsername!', style: TextStyle(fontSize: 24))
            else if (error != null)
              Text(error!, style: TextStyle(color: Colors.red))
            else
              CircularProgressIndicator(),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                await ref.read(authProvider.notifier).logout();
                if (context.mounted) context.go('/login');
              },
              child: Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}