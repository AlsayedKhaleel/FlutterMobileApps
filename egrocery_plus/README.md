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

## Project Screenshots

The repository includes screenshots from the application. Representative screens are available in the project root:

- `Screenshot_20261128_132327_com.example.egrocery_plus.jpg`
- `Screenshot_20261128_132334_com.example.egrocery_plus.jpg`
- `Screenshot_20261128_132341_com.example.egrocery_plus.jpg`
- `Screenshot_20261128_132346_com.example.egrocery_plus.jpg`

## Notes

This project was developed as a learning-focused e-commerce application and demonstrates practical use of Flutter state management, REST API communication, local storage, navigation, form handling, and media selection.
