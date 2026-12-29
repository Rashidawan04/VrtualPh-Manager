
# VrtualPh Manager

**Independent Android environments inside one Windows desktop application.**

VrtualPh Manager is an open-source Windows application designed to
manage multiple independent Android environments from one workspace.

## Features

- Manage 20+ configured Android instances.
- Embedded Android screen workspace.
- Independent Android application storage.
- Independent accounts and sessions.
- APK installation and management.
- Individual instance controls.
- Resource-aware runtime management.
- Automatic resource monitoring.
- Configurable instance limits.

## Technology

- Flutter and Dart
- Windows Desktop
- Android SDK
- Android Emulator
- Android Debug Bridge (ADB)
- SQLite

## System requirements

- Windows 10 or Windows 11, 64-bit.
- Android SDK and compatible emulator system images.
- Hardware virtualization support.
- RAM and CPU requirements depend on the number of
  concurrently running Android environments.

## Development setup

1. Install Flutter.
2. Install Android Studio and Android SDK.
3. Clone this repository.
4. Run `flutter pub get`.
5. Run `flutter run -d windows`.

## Project status

Phase 1: Windows desktop foundation.

Android runtime integration is under development.

## Performance philosophy

VrtualPh Manager is designed to avoid unnecessary
background resource consumption.

Instances will not automatically start when the
management application launches.

Concurrent runtime capacity depends on available
hardware resources.

## License

MIT License.
