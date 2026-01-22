📈 Flutter Fintech Live Chart
A high-performance real-time cryptocurrency tracking application built with Flutter, demonstrating Clean Architecture, SOLID principles, and Reactive Programming in a fintech context.

🚀 Key Features
Real-time Data Streaming: Live price updates via Binance WebSocket API with zero latency.

Asset Switching: Seamlessly toggle between multiple trading pairs (BTC, ETH, SOL, BNB).

Performance Optimized:

Throttling: UI updates are limited to 50ms intervals using RxDart to prevent CPU spikes.

Memory Management: Circular buffer implementation to keep only the latest 50 data points in memory.

Clean Architecture: Separation of concerns into Data, Domain, and Presentation layers for maximum testability and scalability.

🛠 Tech Stack
State Management: Flutter BLoC (Business Logic Component).

Architecture: Feature-first Clean Architecture.

Dependency Injection: GetIt (Service Locator).

Reactive Streams: RxDart for advanced stream manipulation.

Data Handling: fpdart for Functional Programming (Either type for error handling).

Visuals: fl_chart for smooth, performant line charts.

🏗 Project Structure
Plaintext

lib/
├── core/               # Shared utilities, failures, and themes
├── features/           # Feature-based modules
│   └── chart/          # Chart module
│       ├── data/       # Models, DTOs, and WebSocket implementations
│       ├── domain/     # Pure business logic (Entities, Use Cases, Repositories)
│       └── presentation/ # BLoC and UI components (Widgets, Pages)
└── injection_container.dart # Dependency Injection setup
🛡 Security & Best Practices (2026 Standards)
Error Handling: Implemented using the Either monad to ensure all failure states (connection loss, API errors) are handled at the UI level.

Immutability: All states and entities are immutable to prevent side effects and optimize Flutter's build cycles.

Resource Management: Automatic stream subscription disposal to prevent memory leaks in long-running fintech sessions.