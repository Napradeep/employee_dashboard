

# 🏢 Employee Dashboard App

A **production-grade Flutter Employee Dashboard Application** built using **Clean Architecture**, **Provider state management**, and a modern, scalable UI design.
This project demonstrates best practices in **code structure, maintainability, and real-world app development**.

---

## 🚀 Overview

This application provides employees with a centralized dashboard to manage daily activities such as attendance, leave tracking, and requests. It is designed with scalability and performance in mind, making it suitable for real-world enterprise use.

---

## 📱 Features

* 🔐 Authentication with email validation and secure login flow
* 💾 Session persistence across app restarts
* 📊 Dashboard with dynamic greeting and key metrics
* 📦 Expandable sections for attendance, leaves, and holidays
* ⚡ Quick actions: Apply Leave, Mark Attendance, Requests, Profile
* 🔄 Pull-to-refresh with real-time updates
* ⏳ Shimmer loading states
* ❌ Error handling with retry option
* 🚪 Secure logout with confirmation

---

## 🏗️ Architecture

Follows **Clean Architecture**:

* **Presentation Layer** → UI & state management
* **Domain Layer** → Business logic
* **Data Layer** → API & data handling


lib/
├── core/
├── features/
│   ├── auth/
│   └── dashboard/
├── router/
└── main.dart


---

## 🧰 Tech Stack

* Flutter & Dart
* Provider (State Management)
* Dio (API Client)
* GoRouter (Navigation)
* SharedPreferences (Local Storage)
* Equatable & Dartz
* Flutter Animate & Shimmer

---

## ⚙️ Getting Started

### Prerequisites

* Flutter SDK >= 3.0.0
* Dart SDK >= 3.0.0
* Android Studio / VS Code

### Installation


git remote add origin https://github.com/Napradeep/employee_dashboard.git
cd employee_dashboard
flutter pub get
flutter run

---

## 🔑 Demo Credentials


Email:    admin@veda.com
Password: admin123


---

## 🔌 API Integration

Currently uses a mock API.

To connect a real API:

1. Set base URL in:

```
lib/core/network/api_endpoints.dart
```

2. Replace mock logic in:

* AuthRemoteDataSource
* DashboardRemoteDataSource

3. Use DioClient for API calls

---

## 🎨 UI Design

* Dark theme with modern UI
* Gradient stat cards
* Smooth animations
* Clean and minimal layout

---

## ⚡ Performance

* Uses const widgets
* Optimized rebuilds with Provider
* Parallel API calls using Future.wait
* Efficient scrolling

---

## 📁 State Management

* **AuthProvider** → login, logout, session
* **DashboardProvider** → dashboard data & refresh




