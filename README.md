# 🏢 Employee Dashboard App

A **production-ready Flutter Employee Dashboard Application** built with **Clean Architecture**, **Provider state management**, and a modern dark UI.

---

## 📱 Screenshots

> Login Screen → Dashboard with stats, expandable sections, and pull-to-refresh.

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- Android Studio / VS Code with Flutter extension

### Setup

```bash
# 1. Clone the repository
git clone https://github.com/<your-username>/employe_dashboard.git
cd employe_dashboard

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

### Demo Credentials

```
Email:    admin@veda.com
Password: admin123
```
> OR use any valid email + any password ≥ 6 characters.

---

## 🏗️ Architecture

This project follows **Clean Architecture** with three distinct layers per feature:

```
lib/
├── core/                        # Shared utilities, constants, theme, network
│   ├── constants/               # AppColors, AppStrings, AppDimensions
│   ├── errors/                  # Typed Failure classes (ServerFailure, etc.)
│   ├── network/                 # DioClient (singleton + interceptors)
│   ├── theme/                   # AppTheme (Material 3 dark)
│   └── utils/                   # Validators, Extension methods
│
├── features/
│   ├── auth/
│   │   ├── data/                # UserModel, AuthRemoteDataSource, AuthRepositoryImpl
│   │   ├── domain/              # UserEntity, AuthRepository (abstract), LoginUseCase
│   │   └── presentation/        # AuthProvider (ChangeNotifier), LoginPage, CustomTextField
│   │
│   └── dashboard/
│       ├── data/                # StatsModel+, datasources, repository impl
│       ├── domain/              # Entities, abstract repository, use cases
│       └── presentation/        # DashboardProvider, DashboardPage, reusable widgets
│
├── router/                      # GoRouter with auth redirect guard
└── main.dart                    # Entry point — MultiProvider DI wiring
```

### Layer Responsibilities

| Layer | Responsibility |
|---|---|
| **Domain** | Business logic — pure Dart, no Flutter/external deps |
| **Data** | API calls, JSON mapping, local caching |
| **Presentation** | UI, ChangeNotifier providers, widget tree |

---

## 🧰 Tech Stack & Packages

| Package | Version | Why |
|---|---|---|
| `provider` | ^6.1.2 | Lightweight, official state management |
| `dio` | ^5.7.0 | Powerful HTTP client with interceptors |
| `go_router` | ^14.6.2 | Declarative, type-safe navigation |
| `google_fonts` | ^6.2.1 | Poppins typography |
| `flutter_animate` | ^4.5.0 | Micro-animations without boilerplate |
| `shimmer` | ^3.0.0 | Loading skeleton screens |
| `dartz` | ^0.10.1 | `Either<Failure, T>` for functional error handling |
| `equatable` | ^2.0.5 | Value equality for entities |
| `shared_preferences` | ^2.3.3 | Session persistence |
| `intl` | ^0.19.0 | Date formatting |

---

## 🎯 Key Features

- ✅ **Login** with email format + empty field validation
- ✅ **Session persistence** — stays logged in on app restart
- ✅ **Dashboard** with dynamic greeting (Good Morning/Afternoon/Evening)
- ✅ **Stat cards** — attendance %, leaves taken, pending requests, working days
- ✅ **Expandable cards** — attendance (7 days), leaves (5 records), holidays
- ✅ **Quick actions** — Apply Leave, Mark Attendance, Requests, Profile
- ✅ **Pull-to-refresh** for live data updates
- ✅ **Shimmer loading** skeletons matching real layout
- ✅ **Typed error states** with retry button
- ✅ **Logout** with confirmation dialog
- ✅ **GoRouter redirect** guards based on auth state

---

## 🔌 API Integration

The app uses a **mock data source** that simulates real API calls with realistic delays.

To connect a real API:
1. Open `lib/core/network/api_endpoints.dart` and set `baseUrl`
2. In `AuthRemoteDataSourceImpl`, uncomment the `DioClient` and replace the mock logic
3. In `DashboardRemoteDataSourceImpl`, replace mock methods with `_client.get(ApiEndpoints.xxx)`

---

## 🎨 UI Design Decisions

- **Dark theme** with purple (`#6C63FF`) primary and teal (`#00D4AA`) accent
- **Gradient stat cards** with colored drop shadows
- **Poppins** Google Font for modern typography
- **flutter_animate** for entrance animations with staggered delays
- **AnimationController** for smooth expand/collapse in ExpandableCard
- Glassmorphism-inspired card styling with subtle borders

---

## 🏃 Performance Tips

- `const` constructors throughout for widget reuse
- `Consumer<T>` scoped to minimal rebuild zones
- `Future.wait([])` for parallel API calls in DashboardProvider
- `SliverList` + `CustomScrollView` for large lists
- `BouncingScrollPhysics` for iOS-feel scrolling

---

## 📁 State Management (Provider)

```
AuthProvider (ChangeNotifier)
  - status: AuthStatus (initial/loading/authenticated/unauthenticated/error)
  - user: UserEntity?
  - login() / logout() / checkSession()

DashboardProvider (ChangeNotifier)
  - status: DashboardStatus
  - stats, leaves, holidays, attendance
  - loadDashboard() — parallel Future.wait
  - refresh()
```

---

## 🤝 Contributing

Pull requests welcome. For major changes, open an issue first.

---

## 📄 License

MIT © 2026 Veda Printer Web
