import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers/backend_provider.dart';
import 'screens/login.dart';
import 'screens/dashboard.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backend = ref.watch(pocketBaseProvider);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Solar Sense',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: backend.when(
        loading: () =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (e, s) => const LoginScreen(),
        data: (b) =>
            b.isAuthenticated ? const DashboardScreen() : const LoginScreen(),
      ),
    );
  }
}
