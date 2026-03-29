import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myiam_flutter_sdk/myiam_flutter_sdk.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<MyiamUser> _fetchUser(WidgetRef ref, MyiamTokens tokens) async {
    final api = ref.read(myiamApiProvider);
    final userMe = await api.getUser(accessToken: tokens.accessToken);
    return MyiamUser(
      uid: userMe.uid,
      serviceUid: userMe.serviceUid,
      username: userMe.username,
      authority: userMe.authority,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(authNotifierProvider, (previous, next) {
      if (next is AuthStateAuthenticated) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    });

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'MyIAM Flutter',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 48),
            FilledButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => LoginScreen(
                      onLogin: (tokens) => _fetchUser(ref, tokens),
                      onBack: () => Navigator.of(context).pop(),
                      mode: MyiamWebViewMode.inAppWebView,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.login),
              label: const Text('로그인'),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SignupScreen(
                      onSignup: (tokens) => _fetchUser(ref, tokens),
                      onBack: () => Navigator.of(context).pop(),
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.person_add),
              label: const Text('회원가입'),
            ),
          ],
        ),
      ),
    );
  }
}
