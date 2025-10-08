
# E-Commerce App Blueprint

## Overview

This document outlines the architecture and implementation of a Flutter-based e-commerce application. The app allows users to browse products, add them to a cart and wishlist, and place orders. The backend is powered by Firebase, utilizing Firestore for the database and Firebase Authentication for user management.

## Features

### User Authentication

*   Users can sign up and sign in using email and password.
*   Authentication state is managed using the `firebase_auth` package.
*   An `AuthService` class encapsulates all authentication-related logic.

### Product Browsing

*   Products are stored in a `products` collection in Firestore.
*   The `ProductProvider` fetches and manages product data.
*   The home screen displays a grid of products.
*   A product details screen shows more information about a selected product.

### Shopping Cart

*   The `CartProvider` manages the user's shopping cart.
*   Cart data is stored in a subcollection under the user's document in Firestore.
*   Users can add, remove, and update the quantity of items in their cart.

### Wishlist

*   The `WishlistProvider` manages the user's wishlist.
*   Wishlist data is stored in a subcollection under the user's document in Firestore.
*   Users can add and remove items from their wishlist.

### Orders

*   The `OrderProvider` manages user orders.
*   Orders are stored in a top-level `orders` collection and a subcollection under the user's document.
*   Users can place orders from their cart.
*   An order history screen displays a list of past orders.
*   An order details screen shows the details of a specific order.

### State Management

*   The `provider` package is used for state management.
*   Separate providers are created for products, cart, wishlist, and orders.
*   `ChangeNotifier` and `ChangeNotifierProvider` are used to manage and expose state to the UI.
*   Loading states are implemented in all providers to show loading indicators in the UI.

### Routing

*   The `go_router` package is used for declarative routing.
*   Routes are defined for all screens, including home, product details, cart, wishlist, checkout, and order history.

### UI

*   The UI is built using Flutter's Material Design widgets.
*   A consistent theme is defined in `main.dart`.
*   Loading indicators are displayed while data is being fetched.
*   Error handling is implemented to show informative messages to the user.
*   The UI is designed to be responsive and work on different screen sizes.

## Project Structure

```
lib/
├── models/
│   ├── product.dart
│   ├── cart_item.dart
│   ├── order.dart
│   └── user.dart
├── providers/
│   ├── product_provider.dart
│   ├── cart_provider.dart
│   ├── wishlist_provider.dart
│   └── order_provider.dart
├── screens/
│   ├── home_screen.dart
│   ├── product_details_screen.dart
│   ├── cart_screen.dart
│   ├── wishlist_screen.dart
│   ├── checkout_screen.dart
│   ├── order_history_screen.dart
│   ├── order_details_screen.dart
│   └── login_screen.dart
├── services/
│   └── auth_service.dart
├── widgets/
│   └── product_card.dart
└── main.dart
```

## Current Plan

The current plan was to add loading indicators to all screens that fetch data from Firebase. This has been completed. The following tasks were performed:

*   Added a `_isLoading` flag to the `ProductProvider`, `CartProvider`, `WishlistProvider`, and `OrderProvider`.
*   Wrapped the UI of the `home_screen.dart`, `cart_screen.dart`, `wishlist_screen.dart`, `order_history_screen.dart`, `checkout_screen.dart` and `product_details_screen.dart` in a `Consumer` widget to show a `CircularProgressIndicator` while `_isLoading` is true.
*   Updated the `_loadOrders` method in the `OrderProvider` to correctly fetch order data.
*   Created the `order_details_screen.dart` to display the details of a specific order.
