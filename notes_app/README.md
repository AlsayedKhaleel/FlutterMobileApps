# Notes App

Notes App is a cross-platform Flutter application that provides a simple, four-screen experience for creating and organizing personal notes. The app supports complete CRUD functionality and stores notes locally on the device, so saved data remains available between app sessions.

The app follows the Model-View-ViewModel (MVVM) pattern, using Bloc/Cubit to manage application state and Hive for local data persistence. The project demonstrates Flutter state management, navigation, reusable widgets, form handling, and local storage.

## Features

- Create new notes with a title and content
- Read and view the complete list of saved notes
- Update existing notes
- Delete notes
- Persist notes locally using Hive
- Display an empty state when no notes are available
- Manage note data and UI state with Bloc/Cubit
- Follow the MVVM architecture with `HomeCubit` as the ViewModel

## Screenshots

Scroll through the screenshots to see the notes list, empty state, note editor, and confirmation dialogs.

### Notes list

<img src="./Screenshot_20261120_221017_com.example.simple_notes_app.jpg" width="300" alt="Notes list with saved notes">

<img src="./Screenshot_20261120_221021_com.example.simple_notes_app.jpg" width="300" alt="Notes list showing the delete action">

<img src="./Screenshot_20261120_221024_com.example.simple_notes_app.jpg" width="300" alt="Delete confirmation dialog">

<img src="./Screenshot_20261120_221031_com.example.simple_notes_app.jpg" width="300" alt="Notes list with saved notes">

### Create and edit notes

<img src="./Screenshot_20261120_221111_com.example.simple_notes_app.jpg" width="300" alt="Note editor with a title">

<img src="./Screenshot_20261120_221132_com.example.simple_notes_app.jpg" width="300" alt="Note editor with title and content">

<img src="./Screenshot_20261120_221137_com.example.simple_notes_app.jpg" width="300" alt="Discard changes confirmation dialog">

<img src="./Screenshot_20261120_221148_com.example.simple_notes_app.jpg" width="300" alt="Note editor showing an existing note">

### Empty state and saved note

<img src="./Screenshot_20261120_221141_com.example.simple_notes_app.jpg" width="300" alt="Empty notes list with create your first note prompt">

<img src="./Screenshot_20261128_135436_com.example.simple_notes_app.jpg" width="300" alt="Empty notes list">

<img src="./Screenshot_20261128_135556_com.example.simple_notes_app.jpg" width="300" alt="Saved note open in the editor">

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
    |-- edit_note/
    |   `-- view/
    `-- home/
        |-- cubit/
        |-- model/
        `-- view/
```

## Architecture: MVVM

- **Model:** `NoteModel` represents a note's title, content, and color.
- **ViewModel:** `HomeCubit` loads notes and handles creating, editing, and deleting them, emitting states for the UI.
- **View:** `HomeScreen` and `EditNoteScreen` display notes and collect user input, reacting to Cubit state where applicable.
- **Persistence:** `HiveHelper` stores notes locally on the device.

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
