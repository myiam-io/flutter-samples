import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myiam_flutter_sdk/myiam_flutter_sdk.dart';

import 'screens/home_screen.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(
    ProviderScope(
      overrides: [
        authConfigProvider.overrideWithValue(
          const MyiamConfig(
            serviceUid: String.fromEnvironment('SERVICE_UID'),
            oauth2ClientId: String.fromEnvironment('OAUTH2_CLIENT_ID'),
            apiKey: String.fromEnvironment('API_KEY'),
            redirectScheme: String.fromEnvironment('REDIRECT_SCHEME'),
            redirectHost: String.fromEnvironment('REDIRECT_HOST'),
            myiamAppUrl: "http://localhost:8081",
            myiamApiUrl: "http://localhost:8085",
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);

    return MaterialApp(
      title: 'MyIAM Flutter Quickstart',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: switch (authState) {
        AuthStateLoading() => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
        AuthStateAuthenticated() => const DashboardScreen(),
        AuthStateUnauthenticated() => const HomeScreen(),
        AuthStateError() => const HomeScreen(),
      },
    );
  }
}
