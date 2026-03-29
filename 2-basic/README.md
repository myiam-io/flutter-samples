# MyIAM Flutter 샘플 앱

`myiam_flutter_sdk`를 사용한 인증 샘플 앱입니다.

## 기능

- 로그인 / 회원가입 (OAuth2 PKCE)
- 대시보드 (사용자 정보 표시)
- API 테스터 (토큰, 사용자, 서비스 사용자, 사용자 동작 API)
- 로그아웃

## 설정

`lib/main.dart`에서 MyiamConfig 값을 수정합니다:

```dart
MyiamConfig(
  serviceUid: 'YOUR_SERVICE_UID',
  oauth2ClientId: 'YOUR_CLIENT_ID',
  apiKey: 'YOUR_API_KEY',
  redirectScheme: 'myiamsample',
  redirectHost: 'oauth2callback',
)
```

## 실행

```bash
flutter pub get
flutter run
```

## 플랫폼 설정

딥링크 설정은 이미 포함되어 있습니다:

- **Android**: `android/app/src/main/AndroidManifest.xml` — `myiamsample://oauth2callback`
- **iOS**: `ios/Runner/Info.plist` — URL Scheme `myiamsample`
