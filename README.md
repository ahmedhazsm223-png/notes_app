# 📝 Notes App

A clean, offline-first note-taking app built with **Flutter**, using **Cubit (flutter_bloc)** for state management and **Hive** for fast local storage.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)
![State](https://img.shields.io/badge/State-Cubit%20%2F%20BLoC-0A66C2?style=flat)
![Storage](https://img.shields.io/badge/Storage-Hive-FFB300?style=flat)

## ✨ Features

- ➕ Add notes with a title and content from a bottom sheet with form validation
- ✏️ Edit existing notes, including their color
- 🗑️ Delete notes
- 🎨 Color-code each note from a color palette
- 📅 Each note keeps its creation date
- 🌗 Switch between dark and light themes
- 💾 Fully offline: notes are saved locally with Hive

## 🧱 Tech Stack

| Area | Package |
|---|---|
| State management | [`flutter_bloc`](https://pub.dev/packages/flutter_bloc) (Cubit) |
| Local database | [`hive`](https://pub.dev/packages/hive) + [`hive_flutter`](https://pub.dev/packages/hive_flutter) |
| Date formatting | [`intl`](https://pub.dev/packages/intl) |

## 🗂️ Project Structure

```
lib/
├── cubits/
│   ├── add_note_cubit/   # Adding a note (loading / success / failure states)
│   └── note_cubit/       # Loading and refreshing all notes
├── modal/                # NoteModal + generated Hive adapter
├── views/                # Notes list and edit screens
├── widgets/              # Reusable UI components
├── constants.dart
├── simple_bloc_observer.dart
└── main.dart
```

## 🚀 Getting Started

```bash
git clone https://github.com/ahmedhazsm223-png/notes_app.git
cd notes_app
flutter pub get
flutter run
```

Requires the Flutter SDK (Dart 3).

## 👤 Author

**Ahmed Hazem**, Flutter Developer · [GitHub](https://github.com/ahmedhazsm223-png)
