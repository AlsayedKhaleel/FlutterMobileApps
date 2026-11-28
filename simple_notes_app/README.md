# Notes App

Notes App is a cross-platform Flutter application that provides a simple, four-screen experience for creating and organizing personal notes. The app supports complete CRUD functionality and stores notes locally on the device, so saved data remains available between app sessions.

Bloc/Cubit manages application state, while Hive provides fast local data persistence. The project demonstrates Flutter state management, navigation, reusable widgets, form handling, and local storage.

## Features

- Create new notes with a title and content
- Read and view the complete list of saved notes
- Update existing notes
- Delete notes
- Persist notes locally using Hive
- Display an empty state when no notes are available
- Manage note data and UI state with Bloc/Cubit

## Technologies

- **Flutter** and **Dart**
- **Bloc/Cubit** for state management
- **Hive** for local data persistence

## Application Structure

```text
lib/
|-- core/
|   |-- helpers/
|   `-- widgets/
`-- features/
    |-- add_note/
    |   |-- cubit/
    |   `-- view/
    `-- home/
        |-- cubit/
        |-- model/
        `-- view/
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- An Android, iOS, web, or desktop device/emulator

### Installation

1. Clone the repository:

   ```bash
   git clone <repository-url>
   cd notes_app
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the application:

   ```bash
   flutter run
   ```

## Local Storage

Hive initializes and opens a local notes box when the app starts. Note data is stored in [lib/core/helpers/hive_helper.dart](lib/core/helpers/hive_helper.dart), including the note title, content, and color index.

## State Management

The app uses separate Bloc/Cubit classes for home and note creation features. The home Cubit loads, creates, and deletes notes, while Bloc states control the displayed UI.
