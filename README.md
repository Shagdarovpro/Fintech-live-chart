# 📈 Fintech Live Chart

A high-performance real-time cryptocurrency charting application built with Flutter. This project demonstrates **Clean Architecture**, **BLoC state management**, and **WebSocket integration** for live data streaming.

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![Build Status](https://github.com/Shagdarovpro/Fintech-live-chart/actions/workflows/ci.yml/badge.svg)

## ✨ Key Features
* **Real-time Updates:** Live price streaming via WebSockets.
* **Historical Data:** Fetches past price points for initial chart population.
* **Smooth Visuals:** Interactive charts built with `fl_chart` featuring gradients and tooltips.
* **Production-Ready:** Comprehensive error handling and loading states.

## 🏗 Architecture & Tech Stack
This project follows **Uncle Bob's Clean Architecture** principles:
* **Presentation Layer:** Flutter BLoC for predictable state management.
* **Domain Layer:** Pure business logic with UseCases and Entities (no dependencies).
* **Data Layer:** Repositories, Data Sources (WebSocket & REST API), and DTOs.
* **Dependency Injection:** `get_it` for decoupling layers.
* **Functional Programming:** `fpdart` for robust error handling with `Either`.



## 🧪 Testing & CI/CD
Quality is guaranteed by:
* **Unit Tests:** Testing business logic and UseCases.
* **BLoC Tests:** Validating state transitions for all user scenarios.
* **GitHub Actions:** Automated CI pipeline running tests and analysis on every push.

## 🚀 Getting Started
1.  **Clone the repo:** `git clone https://github.com/Shagdarovpro/Fintech-live-chart.git`
2.  **Install dependencies:** `flutter pub get`
3.  **Run tests:** `flutter test`
4.  **Run the app:** `flutter run`
