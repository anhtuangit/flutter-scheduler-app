# Flutter Scheduler App

A modern task scheduling and productivity application built with Flutter. This project was developed to demonstrate fundamental Flutter development skills, including UI design, local data storage, state management, and notification handling.

## Overview

Flutter Scheduler App helps users manage daily tasks, organize schedules, and receive reminders through local notifications. The application works offline and stores data locally using SQLite.

## Features

### Task Management

* Create new tasks
* View task list
* Edit existing tasks
* Delete tasks
* Mark tasks as completed

### Schedule & Reminder

* Set due date and time
* Local notification reminders
* Enable or disable notifications

### Data Persistence

* Offline-first application
* SQLite local database
* Automatic data retention between sessions

### User Experience

* Modern Flutter UI
* Dark/Light theme support
* Responsive layout
* Smooth navigation between screens

## Screenshots

> Add your screenshots here after capturing the application UI.

### Home Screen

![Home Screen](assets/screenshots/home.png)

### Add Task Screen

![Add Task](assets/screenshots/add_task.png)

### Settings Screen

![Settings](assets/screenshots/settings.png)

## Technologies Used

### Framework

* Flutter
* Dart

### State Management

* Provider

### Local Storage

* SQLite (sqflite)

### Notifications

* flutter_local_notifications
* timezone

### Additional Packages

* intl
* path

## Project Structure

```text
lib/
├── models/
├── providers/
├── services/
├── screens/
├── widgets/
└── main.dart
```

## Getting Started

### Prerequisites

* Flutter SDK
* Android Studio or VS Code
* Android SDK

### Installation

Clone the repository:

```bash
git clone <repository-url>
```

Navigate to the project directory:

```bash
cd flutter-scheduler-app
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

Build release APK:

```bash
flutter build apk --release
```

## Skills Demonstrated

This project demonstrates the following Flutter development skills:

* Flutter widget composition
* Stateful and Stateless widgets
* Navigation and routing
* Form validation
* State management with Provider
* Local database integration (SQLite)
* Notification scheduling
* Clean project organization
* Responsive UI development
* Basic software architecture principles

## Future Improvements

* Task categories
* Search and filtering
* Cloud synchronization
* User authentication
* Calendar integration
* Statistics dashboard

## Author

Flutter Developer (Fresher)

This project was built as part of my Flutter learning journey and portfolio development.

## License

This project is available for educational and portfolio purposes.
