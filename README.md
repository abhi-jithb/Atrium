&#x20;\<div align="center">

&#x20; \<img src="assets/images/logo/logo.png" alt="Atrium Logo" width="160" />

# Atrium

### Your life. Your memories. Your journey.

A personal life archive to capture your dreams, preserve your experiences, manage your finances, and keep track of the things that matter.

&#x20; \<p>     \<img src="[https://img.shields.io/badge/Flutter-App-02569B?logo=flutter&logoColor=white](https://img.shields.io/badge/Flutter-App-02569B?logo=flutter\&logoColor=white)" alt="Flutter" />     \<img src="[https://img.shields.io/badge/Platform-Android-3DDC84?logo=android&logoColor=white](https://img.shields.io/badge/Platform-Android-3DDC84?logo=android\&logoColor=white)" alt="Android" />     \<img src="[https://img.shields.io/badge/Version-1.0.0-blue](https://img.shields.io/badge/Version-1.0.0-blue)" alt="Version 1.0.0" />     \<img src="[https://img.shields.io/badge/Status-Personal%20Project-orange](https://img.shields.io/badge/Status-Personal%20Project-orange)" alt="Personal Project" />   \</p>

**A space for everything that makes your life yours.**

\</div>

---

## About Atrium

Life is made up of dreams, experiences, achievements, memories, responsibilities, and countless little things we don't want to forget.

Atrium is a personal life archive built to bring these things together in one place.

Instead of scattering important parts of life across different apps, notes, and notebooks, Atrium provides a dedicated space to document and organize your personal journey.

It is designed around one simple idea:

> Your life deserves a place to be remembered.

## Features

| Feature         | Description                                                                    |
| --------------- | ------------------------------------------------------------------------------ |
| 🌱 Dreams       | Document your dreams, aspirations, and things you want to achieve.             |
| 📖 Lessons      | Preserve lessons, thoughts, and experiences learned throughout life.           |
| 💰 Money        | Track income, spending, and remaining balances.                                |
| 🏍️ Bike        | Keep bike information, service history, expenses, and notifications organized. |
| 🎂 Birthdays    | Keep track of important birthdays.                                             |
| 🏆 Achievements | Preserve milestones and personal accomplishments.                              |

## Tech Stack

Atrium is built with Flutter and uses a local-first architecture.

| Technology | Purpose                              |
| ---------- | ------------------------------------ |
| Flutter    | Cross-platform application framework |
| Dart       | Programming language                 |
| Riverpod   | State management                     |
| GoRouter   | Navigation                           |
| Drift      | Local database and persistence       |
| SQLite     | Database engine                      |

## Project Structure

```text
lib/
├── core/
│   ├── notifications/
│   ├── router/
│   └── theme/
│
├── database/
│   ├── daos/
│   ├── tables/
│   ├── app_database.dart
│   └── database_provider.dart
│
└── features/
    ├── achievements/
    ├── birthdays/
    ├── dreams/
    ├── home/
    ├── lessons/
    ├── money/
    └── bike/
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or another supported Android development environment
- Git

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/abhi-jithb/Atrium.git
```

**2. Enter the project directory**

```bash
cd Atrium/atrium
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Generate database-related code if required**

```bash
dart run build_runner build
```

**5. Run the application**

```bash
flutter run
```

## Building for Android

To generate a release APK:

```bash
flutter build apk --release
```

To generate an Android App Bundle:

```bash
flutter build appbundle --release
```

Release signing must be configured before generating distributable production builds.

## Project Philosophy

Atrium is more than a productivity application.

It is about building a record of your life — where you started, what you learned, what you achieved, what you dream about, and how you grow over time.

A personal space that becomes more meaningful as the years pass.

## Roadmap

- [ ] Improve the overall user experience
- [ ] Add more personal life archive categories
- [ ] Explore data backup and restore
- [ ] Explore secure data export
- [ ] Continue improving reliability and performance

## Author

\<div align="center">

**Abhijith B**

Developer of Atrium

[GitHub](https://github.com/abhi-jithb)

\</div>

---

\<div align="center">

**Built with purpose. Preserved for life.**

*Atrium — Your personal life archive.*

\</div>
