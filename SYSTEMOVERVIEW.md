# System Overview

This document provides a high-level explanation of how the OrderEase frontend is structured and how its different parts work together. It is designed to help new developers understand the system quickly.

## 🏗️ Architecture

The application follows a standard Flutter architecture using **Provider** for state management and **GoRouter** for navigation.

- **UI (Screens & Widgets):** Displays the interface to the user.
- **Logic (Providers):** Handles data, business logic, and state changes.
- **Navigation (Routes):** Manages movement between different screens.

## 📂 Folder Breakdown

Here is a simple explanation of what each main folder in `lib/` does:

### 1. `screens/` (The Pages)

This folder contains the main pages of the app. Each file represents a full screen that the user sees.

- **Examples:** `home_screen.dart`, `cart_screen.dart`, `login_screen.dart`.

### 2. `widgets/` (The Building Blocks)

These are smaller, reusable UI components used inside screens. They are organized by the feature they belong to.

- **`common/`**: Buttons, text fields, and other generic widgets used everywhere.
- **`cart/`**, **`menu/`**: Widgets specific to those features (e.g., a cart item row).

### 3. `providers/` (The Brain)

This is where the app's logic lives. Providers hold data and tell the UI when to update.

- **`CartProvider`**: Manages the shopping cart (adding items, calculating total).
- **`FavoritesProvider`**: Manages the list of favorite items.
- **`CheckoutProvider`**: Handles address selection and payment details.

### 4. `routes/` (The Map)

Contains the configuration for navigation. It defines which screen to show for a given URL or path.

- **`app_router.dart`**: Defines the routes (e.g., `/home`, `/cart`, `/checkout`).

### 5. `theme/` (The Look)

Defines the app's colors, fonts, and overall style.

- **`app_theme.dart`**: The central place to change the app's visual style.

## 🔄 System Flows

How do the screens connect? Here are the main user journeys:

### 1. Authentication Flow

- **Start:** User opens the app.
- **Splash Screen:** Checks if the user is logged in.
- **Login/Signup:** If not logged in, user sees these screens.
- **Home:** After successful login, user is taken to the Home Screen.

### 2. Ordering Flow

- **Home Screen:** User browses categories and popular items.
- **Item Details:** User clicks an item to see more info and adds it to the cart.
- **Cart Screen:** User reviews selected items.
- **Checkout Screen:** User selects address and payment method, then places the order.
- **Order Status:** User sees a confirmation and current status of the order.

### 3. Tracking Flow

- **Order History:** User views past and active orders.
- **Order Tracking:** User clicks an active order to see its real-time delivery status.

## 💡 How It Works (State Management)

1.  **User Action:** A user clicks "Add to Cart" on the `ItemDetailsScreen`.
2.  **Provider Update:** The button calls a function in `CartProvider`.
3.  **State Change:** `CartProvider` updates its list of items and notifies listeners.
4.  **UI Rebuild:** Any widget listening to `CartProvider` (like the cart badge count or the `CartScreen`) automatically rebuilds to show the new data.
