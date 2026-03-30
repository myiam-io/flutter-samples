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

3. Copy `env.example.json` to `env.json` and fill in your credentials:

```bash
cp env.example.json env.json
```

```json
{
  "SERVICE_UID": "YOUR_SERVICE_UID",
  "OAUTH2_CLIENT_ID": "YOUR_OAUTH2_CLIENT_ID",
  "API_KEY": "YOUR_API_KEY",
  "REDIRECT_SCHEME": "myiamsample",
  "REDIRECT_HOST": "oauth2callback"
}
```

4. Run the app:

```bash
flutter run --dart-define-from-file=env.json
```
