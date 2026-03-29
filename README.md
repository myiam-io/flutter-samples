# MyIAM Flutter Samples

[MyIAM](https://myiam.io) is a cloud-based identity and access management service. It provides authentication features such as login, signup, and token management for your applications.

This repository contains sample Flutter apps that demonstrate how to integrate MyIAM into a Flutter project.

| Sample | Description |
| --- | --- |
| [1-quickstart](./1-quickstart) | A minimal example built by following the [Flutter Quickstart](https://myiam.io/docs/quickstart/flutter) guide |
| [2-basic](./2-basic) | A more complete example with dashboard, API tester, and session management |

## Getting Started

1. Navigate to a sample directory:

```bash
cd 1-quickstart
```

2. Install dependencies:

```bash
flutter pub get
```

3. Configure your credentials in `lib/main.dart`:

```dart
MyiamConfig(
  serviceUid: 'YOUR_SERVICE_UID',
  oauth2ClientId: 'YOUR_CLIENT_ID',
  apiKey: 'YOUR_API_KEY',
  redirectScheme: 'myiamsample',
  redirectHost: 'oauth2callback',
)
```

4. Run the app:

```bash
flutter run
```
