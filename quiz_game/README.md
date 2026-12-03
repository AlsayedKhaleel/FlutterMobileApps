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
- MVVM architecture with Bloc/Cubit

## Screenshots

Scroll through the screens below to see the app in action.

### Home

<img src="./Screenshot_20261120_220647_com.example.quiz_game.jpg" width="300" alt="QuizMaster home screen">

### Quiz

<img src="./Screenshot_20261120_220717_com.example.quiz_game.jpg" width="300" alt="Quiz question with an answer selected">

<img src="./Screenshot_20261120_220721_com.example.quiz_game.jpg" width="300" alt="Quiz question in progress">

<img src="./Screenshot_20261120_220729_com.example.quiz_game.jpg" width="300" alt="Prompt to answer or skip a question">

<img src="./Screenshot_20261120_220749_com.example.quiz_game.jpg" width="300" alt="Quiz question with progress shown">

<img src="./Screenshot_20261120_220818_com.example.quiz_game.jpg" width="300" alt="Another quiz question in progress">

### Results

<img src="./Screenshot_20261120_220942_com.example.quiz_game.jpg" width="300" alt="Quiz results, score, accuracy, and rank">

## Architecture: MVVM

The app follows the Model-View-ViewModel (MVVM) pattern, using Bloc/Cubit for the ViewModel:

- **Model:** `QeustionModel` represents a quiz question, its answer options, and the correct answer.
- **ViewModel:** `QuestionCubit` holds quiz state and handles quiz actions such as selecting, answering, and skipping questions.
- **View:** Flutter screens display the UI and use `BlocBuilder` to react to state changes.

The app starts on the home screen, where the user can begin a new quiz. During play, the ViewModel manages the current question, selected answer, score, and quiz completion. After the final question, the results screen displays the score and ranking information.

The quiz does not require internet access. Questions are available locally, and Hive is used to store and retrieve quiz scores and ranking data.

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
│   ├── home/            # Home screen (View)
│   ├── question/
│   │   ├── model/       # Quiz question model
│   │   ├── cubit/       # Quiz ViewModel and state
│   │   └── view/        # Quiz screen
│   └── result/          # Results screen (View)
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
