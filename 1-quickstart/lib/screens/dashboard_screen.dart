import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myiam_flutter_sdk/myiam_flutter_sdk.dart';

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
                Text('Access Token: ${authState.tokens.accessToken.substring(0, 20)}...'),
                Text('Refresh Token: ${authState.tokens.refreshToken.substring(0, 20)}...'),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    try {
                      await ref
                          .read(authNotifierProvider.notifier)
                          .refreshToken();
                      messenger.showSnackBar(
                        const SnackBar(content: Text('토큰이 갱신되었습니다')),
                      );
                    } catch (e) {
                      messenger.showSnackBar(
                        SnackBar(content: Text('토큰 갱신 실패: $e')),
                      );
                    }
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('토큰 갱신'),
                ),
              ],
            ),
          );
  }
}
