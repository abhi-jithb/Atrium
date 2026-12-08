<div align="center">

<img src="./assets/images/logo/logo.png" alt="Atrium Logo" width="240" height="240" />

# Atrium

### Your life. Your memories. Your journey.

*A personal life archive to capture your dreams, preserve your experiences, manage your finances, and keep track of the things that matter.*

<br />

<img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
<img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
<img src="https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android" />
<img src="https://img.shields.io/badge/SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white" alt="SQLite" />

<img src="https://img.shields.io/badge/version-1.0.0-blue?style=flat-square" alt="Version 1.0.0" />
<img src="https://img.shields.io/badge/architecture-local--first-success?style=flat-square" alt="Local-first" />
<img src="https://img.shields.io/badge/status-personal%20project-orange?style=flat-square" alt="Personal Project" />

<br />
<br />

[**About**](#-about) &nbsp;•&nbsp;
[**Features**](#-features) &nbsp;•&nbsp;
[**Screenshots**](#-screenshots) &nbsp;•&nbsp;
[**Tech Stack**](#-tech-stack) &nbsp;•&nbsp;
[**Getting Started**](#-getting-started) &nbsp;•&nbsp;
[**Roadmap**](#-roadmap)

</div>

<br />

## ✨ About

Life is made of dreams, experiences, achievements, memories, responsibilities, and countless little things we never want to forget.

**Atrium** brings all of that into one place. Instead of scattering your life across notes apps, notebooks, and spreadsheets, you get a single, private space to document and organize your personal journey.

> *Your life deserves a place to be remembered.*

<br />

## 🧭 Features

<table>
  <tr>
    <td width="33%" valign="top">
      <h3>🌱 Dreams</h3>
      Document your dreams, aspirations, and everything you want to achieve.
    </td>
    <td width="33%" valign="top">
      <h3>📖 Lessons</h3>
      Preserve the lessons, thoughts, and experiences you pick up along the way.
    </td>
    <td width="33%" valign="top">
      <h3>💰 Money</h3>
      Track income, spending, and remaining balances at a glance.
    </td>
  </tr>
  <tr>
    <td width="33%" valign="top">
      <h3>🏍️ Bike</h3>
      Keep bike details, service history, expenses, and reminders organized.
    </td>
    <td width="33%" valign="top">
      <h3>🎂 Birthdays</h3>
      Never miss an important birthday again.
    </td>
    <td width="33%" valign="top">
      <h3>🏆 Achievements</h3>
      Celebrate milestones and personal accomplishments.
    </td>
  </tr>
</table>

<br />

<!-- ## 📸 Screenshots -->

<!-- Add your screenshots to atrium/assets/screenshots/ and update the paths below -->

<!-- <div align="center"> -->
  <!-- <img src="atrium/assets/screenshots/home.png" width="22%" alt="Home" /> -->
  <!-- <img src="atrium/assets/screenshots/dreams.png" width="22%" alt="Dreams" /> -->
  <!-- <img src="atrium/assets/screenshots/money.png" width="22%" alt="Money" /> -->
  <!-- <img src="atrium/assets/screenshots/bike.png" width="22%" alt="Bike" /> -->
<!-- </div> -->

<!-- <br /> -->

## 🛠 Tech Stack

Atrium is built with Flutter and follows a **local-first** approach: your data lives on your device.

| | Technology | Purpose |
|---|---|---|
| 💙 | **Flutter** | Cross-platform UI framework |
| 🎯 | **Dart** | Programming language |
| 🧩 | **Riverpod** | State management |
| 🧭 | **GoRouter** | Navigation |
| 🗄️ | **Drift** | Type-safe local database layer |
| 💾 | **SQLite** | Database engine |

<br />

## 🏗 Architecture

```mermaid
flowchart LR
    UI["Features (UI)"] --> P["Riverpod Providers"]
    P --> D["Drift DAOs"]
    D --> S[("SQLite")]
```

<details>
<summary><b>📁 Project structure</b></summary>

<br />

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

</details>

<br />

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- Dart SDK (bundled with Flutter)
- Android Studio or another Android development setup
- Git

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/abhi-jithb/Atrium.git

# 2. Enter the project directory
cd Atrium/atrium

# 3. Install dependencies
flutter pub get

# 4. Generate database code (if required)
dart run build_runner build

# 5. Run the app
flutter run
```

### Building for Android

```bash
# Release APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release
```

> [!NOTE]
> Release signing must be configured before generating distributable production builds.

<br />

## 💡 Project Philosophy

Atrium is more than a productivity app.

It is a record of your life: where you started, what you learned, what you achieved, what you dream about, and how you grow over time. A personal space that becomes more meaningful as the years pass.

<br />

## 🗺 Roadmap

- [ ] Improve the overall user experience
- [ ] Add more personal life archive categories
- [ ] Data backup and restore
- [ ] Secure data export
- [ ] Continued reliability and performance improvements

<br />

## 👤 Author

<div align="center">

**Abhijith B**
<br />
Developer of Atrium

[![GitHub](https://img.shields.io/badge/GitHub-abhi--jithb-181717?style=for-the-badge&logo=github)](https://github.com/abhi-jithb)

</div>

---

<div align="center">

**Built with purpose. Preserved for life.**

*Atrium: your personal life archive.*

</div>
