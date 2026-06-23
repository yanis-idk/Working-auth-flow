import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router/app_router.dart';
import 'services/api_client.dart';

void main() {
  setupDio();
  runApp(ProviderScope(child: MaterialApp.router(routerConfig: router)));
}