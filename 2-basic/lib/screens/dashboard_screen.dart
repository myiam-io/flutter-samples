import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myiam_flutter_sdk/myiam_flutter_sdk.dart';

import '../widgets/api_tester.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);

    ref.listen(authNotifierProvider, (previous, next) {
      if (next is AuthStateUnauthenticated) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    });

    return authState is! AuthStateAuthenticated
        ? const Scaffold(body: Center(child: CircularProgressIndicator()))
        : Scaffold(
            appBar: AppBar(
              title: const Text('대시보드'),
              actions: [
                TextButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const LogoutScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('로그아웃'),
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text('사용자: ${authState.user.username}'),
                Text('UID: ${authState.user.uid}'),
                if (authState.tokens.expiresIn != null)
                  Text('토큰 만료: ${authState.tokens.expiresIn}초 후'),
                const Divider(),
                ApiTester(
                  tokens: authState.tokens,
                  serviceUserUid: authState.user.uid,
                ),
              ],
            ),
          );
  }
}
