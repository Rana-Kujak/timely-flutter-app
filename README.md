
# Timely Flutter App

Timely is a Flutter mobile application for managing medical appointments. It is the mobile client for the Timely backend, which is built with ASP.NET Core and SQL Server.

## Features

- User authentication
- Browse medical departments and services
- View and manage appointments
- Payment-related screens
- Reusable widgets and a navigation drawer

## Technologies

- Flutter
- Dart
- REST API

## Project Structure

```text
lib/
├── appointment/
├── config/
├── department/
├── features/
│   └── auth/
├── payment/
├── services/
├── widgets/
└── main.dart
```

## Backend

The backend repository is available here:

https://github.com/Rana-Kujak/timely-backend

## How to Run

1. Install Flutter and run `flutter doctor`.
2. Clone this repository.
3. Run `flutter pub get`.
4. Configure the API base URL in `lib/config/api_config.dart` for your emulator or physical device.
5. Start the Timely backend.
6. Run `flutter run`.

## Screenshots

Screenshots will be added here.

## Project Status

This project is under development as part of my full-stack development portfolio.
