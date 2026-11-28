# QuizMaster

QuizMaster is a three-screen offline trivia quiz application built with Flutter. It allows users to play a quick global trivia challenge, answer or skip questions, and review their final score without an internet connection.

## Features

- Three main screens: home, quiz, and results
- Multiple-choice trivia questions
- Answer selection and question-skipping support
- Live quiz progress indicator
- Final score, accuracy, and rank summary
- Play again and return to home actions
- Offline data and local score storage with Hive
- Responsive, user-friendly interface
- Application state management with Bloc/Cubit

## How It Works

The app starts on the home screen, where the user can begin a new quiz. During the quiz, a `QuestionCubit` manages the current question, selected answer, score, skipped questions, and completion state. After the final question, the app shows the results screen with the user's score and ranking information.

The quiz does not require internet access. Quiz questions are available locally, and Hive is used to store and retrieve quiz scores and ranking data.

## Built With

- [Flutter](https://flutter.dev/)
- [Dart](https://dart.dev/)
- [flutter_bloc](https://pub.dev/packages/flutter_bloc)
- [Hive](https://pub.dev/packages/hive)
- [Hive Flutter](https://pub.dev/packages/hive_flutter)
- [GetX](https://pub.dev/packages/get)

## Project Structure

```text
lib/
├── core/
│   ├── constants/       # Local quiz questions
│   ├── helpers/         # Colors, Hive, responsive, and text helpers
│   └── widgets/         # Shared app bar and button widgets
├── features/
│   ├── home/            # Home screen
│   ├── question/        # Quiz screen, model, Cubit, and state
│   └── result/          # Results screen
└── main.dart            # Application entry point
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- An emulator or physical device

### Installation

1. Clone the repository:

   ```bash
   git clone <repository-url>
   cd quiz_game
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the app:

   ```bash
   flutter run
   ```
