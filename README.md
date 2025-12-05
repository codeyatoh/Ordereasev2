# OrderEase v2

OrderEase is a modern Flutter application designed for seamless food ordering and delivery management. It provides a user-friendly interface for browsing menus, managing carts, placing orders, and tracking delivery status.

## 🚀 Tech Stack

- **Framework:** Flutter (Dart)
- **State Management:** Provider
- **Navigation:** GoRouter
- **Styling:** Google Fonts, Flutter Lucide Icons
- **Network Images:** Cached Network Image

## 📂 Project Structure

The project is organized into the following main directories within `lib/`:

- **`screens/`**: Contains the full-page views of the application (e.g., Home, Login, Cart, Checkout).
- **`widgets/`**: Reusable UI components, categorized by feature (e.g., `cart`, `menu`, `common`).
- **`providers/`**: State management classes handling business logic and data (e.g., `CartProvider`, `CheckoutProvider`).
- **`routes/`**: Application navigation configuration using GoRouter.
- **`theme/`**: Global application styling and theme definitions.
- **`utils/`**: Helper functions and constants.
- **`main.dart`**: The entry point of the application.
- **`app.dart`**: Root widget setting up Providers, Theme, and Router.

## 🛠️ Installation & Setup

Follow these steps to get the project running on your local machine.

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and configured.
- An IDE (VS Code or Android Studio) with Flutter extensions.

### Steps

1.  **Clone the repository** (if applicable) or navigate to the project directory:

    ```bash
    cd orderease
    ```

2.  **Install dependencies:**

    ```bash
    flutter pub get
    ```

3.  **Run the application:**
    - Connect a device or start an emulator.
    - Run the following command:
      ```bash
      flutter run
      ```

## 📱 Key Features

- **User Authentication:** Login and Signup screens.
- **Menu Browsing:** View items with details and add them to favorites.
- **Cart Management:** Add/remove items and view total cost.
- **Checkout Process:** Secure checkout with address and payment selection.
- **Order Tracking:** Real-time status updates for orders.
- **Profile Management:** Manage saved addresses and settings.
