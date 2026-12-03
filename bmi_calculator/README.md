# BMI Calculator

BMI Calculator is a two-screen Flutter application that calculates Body Mass Index from the user's height and weight. It provides an interactive interface for entering personal measurements and presents the calculated BMI, category, and health guidance on a separate result screen.

Bloc/Cubit manages the user selections and UI updates, including gender, height, weight, and age. The project demonstrates state management, responsive UI construction, navigation, and reusable Flutter widgets.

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
- **Bloc/Cubit** for state management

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

## State Management

`HomeScreenCubit` manages the user's gender, height, weight, and age selections. State changes are emitted as the user adjusts the values, and the application rebuilds the relevant UI components through Bloc.
