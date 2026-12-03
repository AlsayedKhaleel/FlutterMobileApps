# EGrocery Plus

EGrocery Plus is a cross-platform e-commerce mobile application built with Flutter and Dart. It provides a complete grocery shopping experience, from account registration and product browsing to cart management, checkout, address management, and order tracking.

The application integrates with real RESTful APIs using Dio and uses Bloc/Cubit and GetX for state and navigation management. Hive provides local persistence for user sessions and application data.

## Features

- User registration and authentication
- Product categories and product browsing
- Product details and wishlist management
- Shopping cart with quantity control
- Address management
- Payment method selection
- Order placement and order history
- User profile and profile image management
- Device image selection using File Picker
- Persistent local storage using Hive
- RESTful API integration with Dio
- API testing and debugging with Postman

## Screenshots

Browse the app screens below in the order of a typical shopping journey.

### Authentication

<img src="./Screenshot_20261128_132327_com.example.egrocery_plus.jpg" width="300" alt="Enter email to sign in or register">

<img src="./Screenshot_20261128_132334_com.example.egrocery_plus.jpg" width="300" alt="Enter password for an existing account">

<img src="./Screenshot_20261128_133503_com.example.egrocery_plus.jpg" width="300" alt="New account information form">

<img src="./Screenshot_20261128_133520_com.example.egrocery_plus.jpg" width="300" alt="New account information form with name entered">

<img src="./Screenshot_20261128_133531_com.example.egrocery_plus.jpg" width="300" alt="Choose a password to finish registration">

### Home

<img src="./Screenshot_20261128_132341_com.example.egrocery_plus.jpg" width="300" alt="Home screen with location, search, and category cards">

### Categories

<img src="./Screenshot_20261128_132346_com.example.egrocery_plus.jpg" width="300" alt="Categories screen">

### Products and product details

<img src="./Screenshot_20261128_132402_com.example.egrocery_plus.jpg" width="300" alt="Electronics product listing">

<img src="./Screenshot_20261128_132422_com.example.egrocery_plus.jpg" width="300" alt="Product added to cart confirmation">

<img src="./Screenshot_20261128_132428_com.example.egrocery_plus.jpg" width="300" alt="Home and Garden product listing">

<img src="./Screenshot_20261128_132432_com.example.egrocery_plus.jpg" width="300" alt="Product added to cart confirmation">

<img src="./Screenshot_20261128_133324_com.example.egrocery_plus.jpg" width="300" alt="Product details with add to bag action">

### Wishlist

<img src="./Screenshot_20261128_133341_com.example.egrocery_plus.jpg" width="300" alt="Add a product to the wishlist form">

<img src="./Screenshot_20261128_133336_com.example.egrocery_plus.jpg" width="300" alt="Wishlist containing saved products">

<img src="./Screenshot_20261128_133448_com.example.egrocery_plus.jpg" width="300" alt="Wishlist product details with edit and delete actions">

<img src="./Screenshot_20261128_133601_com.example.egrocery_plus.jpg" width="300" alt="Empty wishlist state">

### Cart and checkout

<img src="./Screenshot_20261128_133303_com.example.egrocery_plus.jpg" width="300" alt="Empty cart state">

<img src="./Screenshot_20261128_132353_com.example.egrocery_plus.jpg" width="300" alt="Cart with a product and delivery options">

<img src="./Screenshot_20261128_132438_com.example.egrocery_plus.jpg" width="300" alt="Cart with multiple products">

<img src="./Screenshot_20261128_132444_com.example.egrocery_plus.jpg" width="300" alt="Choose a delivery date">

<img src="./Screenshot_20261128_132450_com.example.egrocery_plus.jpg" width="300" alt="Checkout summary with delivery time, address, and payment method">

### Orders

<img src="./Screenshot_20261128_132507_com.example.egrocery_plus.jpg" width="300" alt="Orders screen with no ongoing orders">

<img src="./Screenshot_20261128_133540_com.example.egrocery_plus.jpg" width="300" alt="Orders screen with no delivered orders">

<img src="./Screenshot_20261128_133553_com.example.egrocery_plus.jpg" width="300" alt="Ongoing order history">

<img src="./Screenshot_20261128_133230_com.example.egrocery_plus.jpg" width="300" alt="Ongoing order with processing status">

<img src="./Screenshot_20261128_133234_com.example.egrocery_plus.jpg" width="300" alt="Delivered order in order history">

<img src="./Screenshot_20261128_133555_com.example.egrocery_plus.jpg" width="300" alt="Order history with no delivered orders">

### Profile and addresses

<img src="./Screenshot_20261128_132357_com.example.egrocery_plus.jpg" width="300" alt="Account menu with profile, orders, wishlist, and support options">

<img src="./Screenshot_20261128_132459_com.example.egrocery_plus.jpg" width="300" alt="Edit profile details and profile image">

<img src="./Screenshot_20261128_132502_com.example.egrocery_plus.jpg" width="300" alt="Saved delivery addresses">

## Architecture: MVVM

The app uses an MVVM-style feature structure with Bloc/Cubit:

- **Model:** Feature model classes represent API and app data, such as products, categories, cart items, and orders.
- **ViewModel:** Feature Cubits coordinate app logic, request data through `ApiHelper`, and emit states for the UI.
- **View:** Flutter screens render the interface and react to Cubit state changes.
- **Supporting services:** `ApiHelper` handles REST requests, Hive persists local data, and GetX is used for navigation.

## Technologies

- **Flutter** and **Dart**
- **Bloc/Cubit** for state management
- **GetX** for navigation and application state
- **Dio** for HTTP requests
- **Hive** for local data storage
- **REST APIs**
- **File Picker** for selecting images from the device
- **Postman** for API testing and debugging

## Application Structure

```text
lib/
|-- core/
|   |-- const/
|   |-- enums/
|   |-- extensions/
|   |-- helpers/
|   `-- widgets/
`-- features/
    |-- auth/
    |-- cart/
    |-- edit_profile/
    |-- home/
    |-- more/
    |-- my_address/
    |-- orders/
    |-- payment/
    |-- product_details/
    |-- products/
    |-- splash/
    `-- wishlist/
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
   cd egrocery_plus
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the application:

   ```bash
   flutter run
   ```

## API Configuration

API requests are configured in [lib/core/helpers/api_helper.dart](lib/core/helpers/api_helper.dart) using Dio. The Hive configuration and local storage keys are defined in [lib/core/helpers/hive_helper.dart](lib/core/helpers/hive_helper.dart).

When changing or deploying the application, update the API base URL and verify authentication headers and required request parameters for each endpoint.

## Notes

This project was developed as a learning-focused e-commerce application and demonstrates practical use of Flutter state management, REST API communication, local storage, navigation, form handling, and media selection.
