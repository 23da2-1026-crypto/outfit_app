# OUT FIT - Fashion Store Mobile Application

A complete e-commerce mobile application for a fashion store built with Flutter and Firebase.

## Features

- User Authentication (Sign Up, Sign In, Logout)
- Browse Products by Category
- Product Search
- Product Details with Size Selection
- Shopping Cart (Add, Remove, Update Quantity)
- Checkout Process
- Order History
- User Profile Management
- Settings (Notifications, Language, Currency, Theme)

## Tech Stack

- **Frontend**: Flutter (Dart)
- **Backend**: Firebase
  - Firebase Authentication
  - Cloud Firestore
  - Firebase Storage (for product images)

## Setup Instructions

### Prerequisites

1. Install Flutter SDK
2. Install Android Studio / VS Code
3. Create a Firebase project

### Firebase Setup

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project
3. Register your Android app
4. Download `google-services.json` and place in `android/app/`
5. Enable Authentication (Email/Password)
6. Create Firestore Database
7. Add sample products to Firestore

### Sample Product Data for Firestore

```json
{
  "name": "PLEATED NOIR GOWN",
  "description": "The material is 95% polyester and 5% spandex - soft inside, looks expensive...",
  "price": 9200,
  "rating": 4.9,
  "category": "Woman",
  "imageUrl": "your_image_url",
  "isFeatured": true,
  "reviewCount": 26
}