import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myiam_flutter_sdk/myiam_flutter_sdk.dart';

class ApiTester extends ConsumerWidget {
  final MyiamTokens tokens;
  final String serviceUserUid;

  const ApiTester({
    super.key,
    required this.tokens,
    required this.serviceUserUid,
  });

  void _callApi(
    BuildContext context,
    WidgetRef ref,
    String label,
    Future<Object?> Function() apiCall,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _ResultScreen(label: label, apiCall: apiCall),
      ),
    );
  }

  void _openAction(BuildContext context, WidgetRef ref, Widget action) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          body: SafeArea(child: action),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final api = ref.read(myiamApiProvider);
    final config = ref.read(authConfigProvider);
    final accessToken = tokens.accessToken;
    final uid = serviceUserUid;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('API 테스트', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),

        _SectionTitle('세션 관리'),
        _ApiButton(
          label: '토큰 갱신',
          subtitle: 'authNotifier.refreshToken()',
          onPressed: () {
            final authNotifier = ref.read(authNotifierProvider.notifier);
            _callApi(context, ref, '토큰 갱신', () async {
              final newTokens = await authNotifier.refreshToken();
              return {
                'accessToken': '${newTokens.accessToken.substring(0, 20)}...',
                'expiresIn': newTokens.expiresIn,
              };
            });
          },
        ),

        _SectionTitle('토큰 API'),
        _ApiButton(
          label: '토큰 정보 조회',
          subtitle: 'GET /api/v0/token/info',
          onPressed: () => _callApi(context, ref, '토큰 정보 조회', () async {
            final info = await api.getTokenInfo(accessToken);
            return {
              'active': info.active,
              'expired_at': info.expiredAt,
              'service_user_uid': info.serviceUserUid,
            };
          }),
        ),
        _ApiButton(
          label: '토큰 삭제',
          subtitle: 'POST /api/v0/token/delete',
          onPressed: () => _callApi(context, ref, '토큰 삭제', () async {
            await api.deleteToken(accessToken: accessToken);
            return {'result': 'success'};
          }),
        ),

        _SectionTitle('사용자 API'),
        _ApiButton(
          label: '사용자 정보 조회',
          subtitle: 'GET /api/v0/user/me',
          onPressed: () => _callApi(context, ref, '사용자 정보 조회', () async {
            final user = await api.getUser(accessToken: accessToken);
            return {
              'uid': user.uid,
              'service_uid': user.serviceUid,
              'username': user.username,
              'authority': user.authority,
            };
          }),
        ),

        _SectionTitle('서비스 사용자 API'),
        _ApiButton(
          label: '서비스 사용자 조회',
          subtitle: 'GET /api/v0/service-user/get',
          onPressed: () => _callApi(context, ref, '서비스 사용자 조회', () async {
            final su = await api.getServiceUser(
              accessToken: accessToken,
              serviceUserUid: uid,
            );
            return {
              'uid': su.uid,
              'status': su.status,
              'created_at': su.createdAt,
              'visited_at': su.visitedAt,
              'updated_at': su.updatedAt,
            };
          }),
        ),
        _ApiButton(
          label: '서비스 사용자 프로필 조회',
          subtitle: 'GET /api/v0/service-user/profile/get',
          onPressed: () =>
              _callApi(context, ref, '서비스 사용자 프로필 조회', () async {
            final profile = await api.getServiceUserProfile(
              accessToken: accessToken,
              serviceUserUid: uid,
            );
            return {
              'service_user_uid': profile.serviceUserUid,
              'status': profile.status,
              'data': profile.data.toJson(),
              'created_at': profile.createdAt,
            };
          }),
        ),

        _SectionTitle('사용자 동작 API'),
        _ApiButton(
          label: '회원 탈퇴',
          subtitle: 'MyiamAction.deregister',
          onPressed: () => _openAction(
            context,
            ref,
            MyiamAction.deregister(
              completeRedirectUrl: config.redirectUri,
              onComplete: () => Navigator.of(context).pop(),
              onBack: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        _ApiButton(
          label: '비밀번호 설정',
          subtitle: 'MyiamAction.setPassword',
          onPressed: () => _openAction(
            context,
            ref,
            MyiamAction.setPassword(
              completeRedirectUrl: config.redirectUri,
              onComplete: () => Navigator.of(context).pop(),
              onBack: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        _ApiButton(
          label: '비밀번호 재설정',
          subtitle: 'MyiamAction.resetPassword',
          onPressed: () => _openAction(
            context,
            ref,
            MyiamAction.resetPassword(
              completeRedirectUrl: config.redirectUri,
              onComplete: () => Navigator.of(context).pop(),
              onBack: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        _ApiButton(
          label: '프로필 수정',
          subtitle: 'MyiamAction.editProfile',
          onPressed: () => _openAction(
            context,
            ref,
            MyiamAction.editProfile(
              completeRedirectUrl: config.redirectUri,
              onComplete: () => Navigator.of(context).pop(),
              onBack: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        _ApiButton(
          label: '이메일 수정',
          subtitle: 'MyiamAction.editEmail',
          onPressed: () => _openAction(
            context,
            ref,
            MyiamAction.editEmail(
              completeRedirectUrl: config.redirectUri,
              onComplete: () => Navigator.of(context).pop(),
              onBack: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        _ApiButton(
          label: '패스키 관리',
          subtitle: 'MyiamAction.passkey',
          onPressed: () => _openAction(
            context,
            ref,
            MyiamAction.passkey(
              completeRedirectUrl: config.redirectUri,
              onComplete: () => Navigator.of(context).pop(),
              onBack: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}

class _ResultScreen extends StatefulWidget {
  final String label;
  final Future<Object?> Function() apiCall;

  const _ResultScreen({required this.label, required this.apiCall});

  @override
  State<_ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<_ResultScreen> {
  String? _result;
  bool _isError = false;

  @override
  void initState() {
    super.initState();
    _execute();
  }

  Future<void> _execute() async {
    try {
      final response = await widget.apiCall();
      if (!mounted) return;
      setState(() {
        _result = _formatResult(response);
        _isError = false;
      });
    } on MyiamApiError catch (e) {
      if (!mounted) return;
      setState(() {
        _result = 'status: ${e.status}\ncode: ${e.code}\nmessage: ${e.message}';
        _isError = true;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _result = e.toString();
        _isError = true;
      });
    }
  }

  String _formatResult(Object? obj) {
    if (obj == null) return '(empty response)';
    try {
      final json = jsonDecode(jsonEncode(obj));
      return const JsonEncoder.withIndent('  ').convert(json);
    } catch (_) {
      return obj.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.label)),
      body: _result == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SelectableText(
                  _result!,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 13,
                    color: _isError
                        ? Theme.of(context).colorScheme.error
                        : null,
                  ),
                ),
              ),
            ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}

class _ApiButton extends StatelessWidget {
  final String label;
  final String subtitle;
  final VoidCallback onPressed;

  const _ApiButton({
    required this.label,
    required this.subtitle,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
