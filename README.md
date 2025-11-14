Flutter Web - Product Dashboard

This is a responsive product management dashboard built with Flutter Web, adhering to modern app architecture principles. It demonstrates clean separation of concerns, robust state management, and a responsive UI that adapts from desktop to mobile.

✨ Features

Responsive UI: Fully adaptive layout that switches from a desktop sidebar to a mobile bottom navigation bar.

Authentication: Mock login flow (admin/admin) with persistent session using shared_preferences and route protection via go_router.

State Management:

BLoC: Manages complex product state (API calls, pagination, sorting, filtering).

Cubit: Manages simple UI state (login form, collapsible sidebar).

Data Operations:

Full CRUD (Add/Edit modals) via dummyjson.com mock API.

Custom API exception handling.

Advanced Data Table:

Pagination: Fetches and displays data in paginated chunks (20 items per page).

Column Sorting: Clickable column headers to sort data locally.

API Search & Filter: Debounced search and category filtering that triggers new API calls.

Theming: Light/Dark mode switcher with a centralized theme file (app_theme.dart).

Clean Architecture: Scalable feature-based folder structure (see below).

🚀 Getting Started

Get Dependencies:

flutter pub get


Run on Chrome (or any web-enabled device):

flutter run -d chrome


Login Credentials:

Email: admin

Password: admin

🔧 Tech Stack

Category

Library

Purpose

State

flutter_bloc

For managing complex state (products) & simple state (login, sidebar).

Routing

go_router

URL-based navigation, route protection, and auth redirects.

Storage

shared_preferences

To persist the user's login session (session persistence).

UI Scaling

flutter_screenutil

For scaling text, padding, and layout across all screen sizes.

UI

google_fonts

For modern, professional typography (Inter font).

Networking

http

For making REST API calls to dummyjson.com.

Utility

intl

For formatting currency (e.g., $1,200.00).

Utility

equatable

For value comparison in BLoC states and events.

📁 Folder Structure

The project uses a feature-based architecture, which is highly scalable and organized.

lib/
├── core/                 # Shared code (theme, storage, router, errors)
│   ├── navigation/       # GoRouter configuration (app_router.dart)
│   ├── storage/          # SharedPreferences singleton (app_storage.dart)
│   ├── theme/            # App theme (app_theme.dart)
│   └── error/            # Custom API exceptions (exceptions.dart)
│
├── features/             # Business features of the app
│   ├── auth/             # Authentication feature
│   │   └── presentation/
│   │       ├── cubit/    # Login logic (login_cubit.dart)
│   │       └── pages/    # Login UI (login_page.dart)
│   │
│   └── product/          # Product management feature
│       ├── data/         # Data layer (API calls, repository)
│       │   ├── datasources/
│       │   └── repositories/
│       ├── domain/       # Clean business logic (entities, interfaces)
│       │   ├── entities/
│       │   └── repositories/
│       └── presentation/ # UI and State Management
│           ├── bloc/     # Product state (product_bloc.dart)
│           ├── cubit/    # Sidebar state (sidebar_cubit.dart)
│           ├── pages/    # Product list/detail pages
│           └── widgets/  # Re-usable widgets (layout, table)
│
└── main.dart             # App entry point (initialization)


Reasoning: This structure keeps all files related to one feature (e.g., product) in one place. The core folder provides shared services (like AppStorage) to all features, promoting code re-use and a clean separation of concerns.