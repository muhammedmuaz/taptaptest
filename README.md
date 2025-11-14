# Flutter Web - Product Dashboard

A responsive product management dashboard built with Flutter Web, featuring modern architecture patterns and adaptive UI design.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Web](https://img.shields.io/badge/Web-Responsive-brightgreen?style=for-the-badge)
![BLoC](https://img.shields.io/badge/State%20Management-BLoC-blue?style=for-the-badge)

## ✨ Features

- **📱 Responsive UI** - Adaptive layout switching from desktop sidebar to mobile bottom navigation
- **🔐 Authentication** - Mock login flow with session persistence and route protection
- **🔄 State Management** - BLoC for complex state & Cubit for simple UI state
- **🗃️ Data Operations** - Full CRUD operations via REST API with custom exception handling
- **📊 Advanced Data Table** - Pagination, column sorting, and API search with debouncing
- **🎨 Theming** - Light/Dark mode switcher with centralized theme management
- **🏗️ Clean Architecture** - Scalable feature-based folder structure

## 🚀 Quick Start

### Prerequisites
- Flutter SDK (3.0 or higher)
- Chrome browser for web development

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd flutter-web-product-dashboard
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Run on Chrome**
   ```bash
   flutter run -d chrome
   ```

### Login Credentials
- **Email:** `admin`
- **Password:** `admin`

## 🛠️ Tech Stack

| Category | Library | Purpose |
|----------|---------|---------|
| **State Management** | `flutter_bloc` | Complex state (products) & simple state (login, sidebar) |
| **Routing** | `go_router` | URL-based navigation, route protection, and auth redirects |
| **Storage** | `shared_preferences` | User session persistence |
| **UI Scaling** | `flutter_screenutil` | Responsive text, padding, and layout scaling |
| **Typography** | `google_fonts` | Modern, professional Inter font |
| **Networking** | `http` | REST API calls to dummyjson.com |
| **Formatting** | `intl` | Currency formatting (e.g., $1,200.00) |
| **Utilities** | `equatable` | Value comparison in BLoC states and events |

## 📁 Project Structure

```
lib/
├── core/                 # Shared application code
│   ├── navigation/       # GoRouter configuration
│   ├── storage/          # SharedPreferences singleton
│   ├── theme/            # App theme configuration
│   └── error/            # Custom API exceptions
│
├── features/             # Business features
│   ├── auth/             # Authentication feature
│   │   └── presentation/
│   │       ├── cubit/    # Login logic
│   │       └── pages/    # Login UI
│   │
│   └── product/          # Product management
│       ├── data/         # Data layer (API, repositories)
│       │   ├── datasources/
│       │   └── repositories/
│       ├── domain/       # Business logic
│       │   ├── entities/
│       │   └── repositories/
│       └── presentation/ # UI & State Management
│           ├── bloc/     # Product state
│           ├── cubit/    # Sidebar state
│           ├── pages/    # Product pages
│           └── widgets/  # Reusable components
│
└── main.dart             # Application entry point
```

## 🎯 Architecture

This project follows **Clean Architecture** principles with a feature-based structure:

- **Separation of Concerns**: Each layer (data, domain, presentation) has distinct responsibilities
- **Testability**: Dependencies are abstracted for easy mocking and testing
- **Scalability**: New features can be added without affecting existing code
- **Maintainability**: Clear boundaries between business logic and implementation details

## 🔄 Data Flow

1. **UI** triggers events to BLoC/Cubit
2. **BLoC/Cubit** processes business logic and communicates with repositories
3. **Repository** handles data operations and API calls
4. **Data Source** performs actual HTTP requests
5. **Response** flows back through the same chain to update UI

## 📱 Responsive Design

The dashboard automatically adapts its layout:

- **Desktop**: Sidebar navigation with full data table
- **Tablet**: Collapsible sidebar with adaptive table
- **Mobile**: Bottom navigation bar with optimized mobile layout

---

**Built with ❤️ using Flutter Web**