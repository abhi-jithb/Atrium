<div align="center"><img src="./assets/images/logo/logo.png" alt="Atrium Logo" width="240" height="240" />Atrium

Your life. Your memories. Your journey.

A personal life archive to capture your dreams, preserve your experiences, manage your finances, and keep track of the things that matter.

<br /><img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
<img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
<img src="https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android" />
<img src="https://img.shields.io/badge/SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white" alt="SQLite" /><img src="https://img.shields.io/badge/version-1.0.0-blue?style=flat-square" alt="Version 1.0.0" />
<img src="https://img.shields.io/badge/architecture-local--first-success?style=flat-square" alt="Local-first" />
<img src="https://img.shields.io/badge/status-personal%20project-orange?style=flat-square" alt="Personal Project" /><br />
<br />"About" (#-about)  • 
"Features" (#-features)  • 
"Screenshots" (#-screenshots)  • 
"Tech Stack" (#-tech-stack)  • 
"Architecture" (#-architecture)  • 
"Getting Started" (#-getting-started)  • 
"Roadmap" (#-roadmap)

</div><br />✨ About

Life is made of dreams, experiences, achievements, memories, responsibilities, and countless little things we never want to forget.

Atrium brings all of that into one place. Instead of scattering your life across notes apps, notebooks, and spreadsheets, you get a single, private space to document and organize your personal journey.

Built with a local-first approach, Atrium keeps personal information on your device and works without depending on a backend or internet connection.

«Your life deserves a place to be remembered.»

<br />🧭 Features

<table>
  <tr>
    <td width="33%" valign="top">
      <h3>🌱 Dreams</h3>
      Document your dreams, aspirations, and the things you want to achieve. Keep your personal direction in one place.
    </td>
    <td width="33%" valign="top">
      <h3>📖 Lessons</h3>
      Preserve lessons, thoughts, and experiences. Create, edit, and organize personal notes.
    </td>
    <td width="33%" valign="top">
      <h3>💰 Money</h3>
      Track income and spending, view remaining balances, filter transactions, and export records to CSV.
    </td>
  </tr>
  <tr>
    <td width="33%" valign="top">
      <h3>🏍️ Bike</h3>
      Manage multiple bike profiles, service and repair history, expenses, insurance, PUC details, and reminders.
    </td>
    <td width="33%" valign="top">
      <h3>🎂 Birthdays</h3>
      Organize birthdays by category, maintain contact details, and receive birthday reminders.
    </td>
    <td width="33%" valign="top">
      <h3>🏆 Achievements</h3>
      Record milestones and accomplishments with descriptions, dates, sorting, and individual detail pages.
    </td>
  </tr>
</table>🔐 Privacy and reminders

- App lock using device authentication, including biometrics or device credentials.
- Local notifications for birthdays and important bike-related dates.
- Notification synchronization to restore scheduled reminders from saved records.
- Local SQLite storage without a required account or backend.

🎮 Character animations — In progress

Atrium is experimenting with animated pixel-art characters inside its feature screens.

The first experiment uses a Zoro sprite sheet in the Achievements section, with the goal of creating a character that walks and roams around the screen.

<br />📸 Screenshots

<!-- Add screenshots to assets/screenshots/ and update the paths below. --><!--
<div align="center">
  <img src="./assets/screenshots/home.png" width="22%" alt="Home" />
  <img src="./assets/screenshots/achievements.png" width="22%" alt="Achievements" />
  <img src="./assets/screenshots/money.png" width="22%" alt="Money" />
  <img src="./assets/screenshots/bike.png" width="22%" alt="Bike" />
</div>
--><br />🛠 Tech Stack

Atrium is built with Flutter and follows a local-first approach: personal data is stored on the device.

Technology| Purpose
Flutter| Application UI framework
Dart| Programming language
Riverpod| State management
GoRouter| Navigation and routing
Drift| Type-safe database layer
SQLite| Local database
flutter_local_notifications| Local notifications
local_auth| Device authentication
share_plus| Sharing and exporting files
CSV| Financial data export

<br />🏗 Architecture

Atrium uses a feature-based architecture with a local database and repository layer.

flowchart TD
    UI["Feature Screens"] --> P["Riverpod Providers"]
    P --> R["Repositories"]
    R --> D["Drift DAOs"]
    D --> DB[("SQLite Database")]

📁 Project structure

lib/
├── core/
│   ├── auth/
│   ├── notifications/
│   ├── router/
│   ├── theme/
│   ├── utils/
│   └── widgets/
│
├── database/
│   ├── daos/
│   ├── tables/
│   ├── app_database.dart
│   └── database_provider.dart
│
├── features/
│   ├── achievements/
│   ├── birthdays/
│   ├── bikes/
│   ├── dreams/
│   ├── home/
│   ├── lessons/
│   └── money/
│
└── main.dart

assets/
├── images/
├── characters/
└── figures/

<br />🚀 Getting Started

Prerequisites

- "Flutter SDK" (https://docs.flutter.dev/get-started/install)
- Dart SDK (bundled with Flutter)
- Android Studio or another Android development setup
- Git

Installation

# 1. Clone the repository
git clone https://github.com/abhi-jithb/Atrium.git

# 2. Enter the Flutter project directory
cd Atrium/atrium

# 3. Install dependencies
flutter pub get

# 4. Generate database code if required
dart run build_runner build --delete-conflicting-outputs

# 5. Run the application
flutter run

Building for Android

# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

«[!NOTE]
Release signing must be configured before generating distributable production builds. Keep signing credentials outside version control.»

<br />💡 Project Philosophy

Atrium is more than a productivity app.

It is a record of your life: where you started, what you learned, what you achieved, what you dream about, and how you grow over time.

The goal is to build something that becomes more meaningful as the years pass.

Private. Personal. Yours.

<br />🗺 Roadmap

- [x] Core personal archive features
- [x] Achievements management
- [x] Birthday management and reminders
- [x] Bike profiles, service records, and expenses
- [x] Money and spending tracker
- [x] Personal lessons
- [x] Local authentication
- [x] Local notification scheduling
- [ ] Complete roaming character animations
- [ ] Data backup and restore
- [ ] Secure data export and import
- [ ] Improve overall user experience
- [ ] Continued reliability and performance improvements

<br />👤 Author

<div align="center">Abhijith B
<br />
Developer of Atrium

""GitHub" (https://img.shields.io/badge/GitHub-abhi--jithb-181717?style=for-the-badge&logo=github)" (https://github.com/abhi-jithb)

</div>---

<div align="center">Built with purpose. Preserved for life.

Atrium: your personal life archive.

</div>