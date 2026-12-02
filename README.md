# 📝 Smart Notes Application

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/)
[![Hive](https://img.shields.io/badge/HiveDB-FF6F00?style=for-the-badge&logo=databricks&logoColor=white)](https://pub.dev/packages/hive)
[![BLoC/Cubit](https://img.shields.io/badge/State_Management-BLoC%2FCubit-blueviolet?style=for-the-badge)](https://pub.dev/packages/flutter_bloc)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

A sleek, fast, and feature-rich **Notes Application** built with **Flutter**. Designed with an **offline-first** approach, it leverages **Hive NoSQL Database** for local persistence and **BLoC / Cubit** for reactive, clean, and scalable state management.

---

## 🎥 App Demo

https://github.com/user-attachments/assets/a192a5c1-f07a-4ea3-a296-bf711cc25079

---

## ✨ Features Overview

- 🚀 **Offline-First Persistence**: Instant local read/write operations with **Hive**.
- ⚡ **Reactive State Management**: Clean separation of business logic and UI using **Flutter BLoC / Cubit**.
- 🎨 **Pastel Color Palette**: Assign custom colors to individual notes for visually appealing organization.
- 🔍 **Real-Time Search**: Instant filtering across stored notes by title and body content.
- 🌗 **Adaptive Dynamic Theme**: Smooth toggling between Light Mode and Dark Mode.
- 🖐️ **Interactive Gestures**: Slide-to-edit and slide-to-delete actions integrated with `flutter_slidable`.

---

## 🛠️ Key Engineering & Refactoring Highlights

Recent refactoring focused on modular architecture, scoped state management, memory safety, and clean separation of concerns:

- 🗂️ **Feature-First Modular Architecture:** Migrated from a flat layer-based layout to self-contained feature modules (`home`, `add_note`, `edit_note`, `settings`, `about_us`, `splash`), isolating each feature's `cubit`, `screen`, and `widgets`.
- 🎯 **Scoped `BlocProvider` Injection:** Moved `NoteCubit` initialization out of the global `main.dart` tree and scoped it directly above `HomeScreen` to avoid unnecessary app-wide state overhead.
- 🧩 **Strict Shared-Widget Isolation:** Extracted only genuinely cross-feature components (`CustomTextFieldWidget`, `ColorPickersWidget`) into `core/widgets`, keeping feature-specific widgets encapsulated within their own modules.
- 🛑 **Memory Leak Prevention:** Refactored `TextEditingController` instances in `AddNoteScreen` and `EditNoteScreen` to manage them within stateful lifecycles with explicit `dispose()` cleanup.
- ⚡ **Hive Initialization Order Fix:** Corrected Hive initialization sequence in `main.dart` by executing `await Hive.initFlutter()` prior to registering adapters and opening boxes to prevent runtime boot crashes.
- 🔑 **Key-Based Hive Mutations:** Updated delete and edit operations to target unique Hive `keys` instead of list indices, eliminating data corruption risks during active search filtering.
- 💬 **User-Friendly Exception Mapping:** Centralized Hive error translation inside `core/errors/hive_error_mapper.dart` for clean, human-readable error states.

---

## 🏗️ Project Architecture & File Structure

The project follows a **Feature-First** modular structure with clear boundaries between shared core utilities, data models, and independent UI features:

```text
lib/
├── core/                         # App-wide shared utilities, constants & common widgets
│   ├── constants/
│   │   ├── app_assets.dart
│   │   └── hive_box_const.dart
│   ├── errors/
│   │   └── hive_error_mapper.dart
│   └── widgets/                  # Strictly cross-feature reusable widgets
│       ├── color_pickers_widget.dart
│       └── custom_text_field_widget.dart
│
├── models/                       # Hive Data Models & generated TypeAdapters
│   ├── notes.dart
│   └── notes.g.dart
│
├── features/                     # Self-contained feature modules
│   ├── home/
│   │   ├── cubit/
│   │   │   ├── note_cubit.dart
│   │   │   └── note_state.dart
│   │   ├── screen/
│   │   │   └── home_screen.dart
│   │   └── widgets/
│   │       ├── disabled_search_widget.dart
│   │       ├── enable_search_widget.dart
│   │       ├── left_drawer_widget.dart
│   │       ├── navigation_drawer.dart
│   │       ├── no_notes_found_widget.dart
│   │       ├── note_item_widget.dart
│   │       ├── notes_feed_widget.dart
│   │       └── notes_list_builder.dart
│   │
│   ├── add_note/
│   │   ├── cubit/
│   │   │   ├── add_note_cubit.dart
│   │   │   └── add_note_state.dart
│   │   ├── screen/
│   │   │   └── add_note_screen.dart
│   │   └── widgets/
│   │       └── add_note_button.dart
│   │
│   ├── edit_note/
│   │   ├── cubit/
│   │   │   ├── edit_note_cubit.dart
│   │   │   └── edit_note_state.dart
│   │   ├── screen/
│   │   │   └── edit_note_screen.dart
│   │   └── widgets/
│   │       └── edit_note_widget.dart
│   │
│   ├── settings/
│   │   └── screen/
│   │       └── settings.dart
│   │
│   ├── about_us/
│   │   └── screen/
│   │       └── about_us_screen.dart
│   │
│   └── splash/
│       └── screen/
│           └── splash_screen.dart
│
├── app.dart                      # Root MaterialApp & Theme configuration
└── main.dart                     # App entry point & Hive initialization
