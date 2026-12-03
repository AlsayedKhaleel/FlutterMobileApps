# BMI Calculator

BMI Calculator is a two-screen Flutter application that calculates Body Mass Index from the user's height and weight. It provides an interactive interface for entering personal measurements and presents the calculated BMI, category, and health guidance on a separate result screen.

The app follows the MVVM design pattern: its screens form the view layer, `HomeScreenCubit` serves as the view model for calculator state and interactions, and `UserBmiModel` handles BMI data and classification. Flutter Bloc/Cubit provides the state-management mechanism used by this architecture. The project also demonstrates responsive UI construction, navigation, and reusable Flutter widgets.

## Screenshots

### Calculator Screen

<div align="center">
  <img src="./Screenshot_20261120_220609_com.example.bmi_calculator.jpg" alt="BMI calculator input screen" width="300">
</div>

### Normal Result

<div align="center">
  <img src="./Screenshot_20261120_220619_com.example.bmi_calculator.jpg" alt="Normal BMI result screen" width="300">
</div>

### Calculator Screen with Updated Measurements

<div align="center">
  <img src="./Screenshot_20261120_220631_com.example.bmi_calculator.jpg" alt="BMI calculator with updated measurements" width="300">
</div>

### Underweight Result

<div align="center">
  <img src="./Screenshot_20261128_135911_com.example.bmi_calculator.jpg" alt="Underweight BMI result screen" width="300">
</div>

### Obesity Result

<div align="center">
  <img src="./Screenshot_20261128_135920_com.example.bmi_calculator.jpg" alt="Obesity BMI result screen" width="300">
</div>

## Features

- Select gender
- Adjust height using a slider
- Adjust weight and age using controls
- Calculate BMI from height and weight
- Display the BMI value on the result screen
- Show one of four BMI categories: Underweight, Normal, Overweight, or Obesity
- Provide category-specific health guidance
- Lock the app to portrait orientation

## Technologies

- **Flutter** and **Dart**
- **MVVM** for application architecture
- **Bloc/Cubit** for view-model state management

## Application Structure

```text
lib/
|-- core/
|   |-- helpers/
|   `-- widgets/
`-- features/
    |-- home/
    |   |-- cubit/
    |   `-- view/
    `-- result/
        |-- model/
        `-- view/
```

The `view` directories contain the UI screens, `HomeScreenCubit` manages home-screen state and interactions, and `UserBmiModel` calculates and classifies BMI results.

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- An Android, iOS, web, or desktop device/emulator

### Installation

1. Clone the repository:

   ```bash
   git clone <repository-url>
   cd bmi_calculator
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the application:

   ```bash
   flutter run
   ```

## BMI Calculation

The BMI model calculates the result using height in centimeters and weight in kilograms:

```text
BMI = weight / (height in meters * height in meters)
```

The result is classified into Underweight, Normal, Overweight, or Obesity and accompanied by a matching status color and health advice.

## Architecture and State Management

The app uses MVVM to separate UI, state/interaction handling, and BMI data logic. `HomeScreenCubit` acts as the view model, managing the user's gender, height, weight, and age selections. It emits state changes through Bloc so the view can rebuild the relevant UI components. `UserBmiModel` calculates BMI and provides its category, color, and guidance for the result view.
