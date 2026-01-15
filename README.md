💊 Medicine Prescriptor (Medicine Tracker App)

![Medicine Prescriptor Banner](assets/banner.png)

🧩 Problem Statement

Many patients forget medicine schedules or take incorrect dosages due to poor tracking systems. This leads to health risks, especially for elderly and chronic patients.

💡 Solution

Medicine Prescriptor is a smart mobile application that helps users:

Track daily medicines

Organize intake by time of day

View schedules via a calendar

Prepare for OCR-based prescription digitization

🎯 Impact

Improves medication adherence

Reduces missed doses

User-friendly for all age groups

Scalable for hospitals and clinics

📱 Features
🔐 Authentication

Firebase Authentication

Login & Signup screens

Secure user session handling

Logout functionality

🏠 Home Screen

Displays Today’s Medicines

Categorized into:

Morning

Afternoon

Night

Checkbox-based tracking for medicine intake

Floating action button to add new medicines

➕ Add Medicine

Add medicine using text input

Planned support for image-based text detection (OCR)

Toggle selection for:

Morning

Afternoon

Night

A medicine can be scheduled multiple times a day

📅 Calendar View

View medicines by date

Date picker to navigate schedules

Tap on a medicine to view detailed information

📄 Medicine Detail Screen

Displays medicine name

Shows scheduled intake timings

Future scope for dosage, notes, and reminders

## 📸 Screenshots

| Splash Screen | Login Screen | Signup Screen |
|--------------|-------------|---------------|
| ![Splash](assets/screenshots/splash.png) | ![Login](assets/screenshots/login.png) | ![Signup](assets/screenshots/signup.png) |

| Home Screen | Add Medicine | Calendar View |
|------------|-------------|---------------|
| ![Home](assets/screenshots/home.png) | ![Add](assets/screenshots/add_medicine.png) | ![Calendar](assets/screenshots/calendar.png) |

| Medicine Detail |
|----------------|
| ![Detail](assets/screenshots/medicine_detail.png) |


## 🔬 Technical Highlights

- Flutter-based cross-platform architecture
- Firebase Authentication for secure login
- Modular screen-based UI design
- Reusable medicine model with multi-time scheduling
- Clean navigation and state handling
- Prepared architecture for OCR & Firestore integration


📂 Project Structure
lib/
 ├── main.dart
 ├── models/
 │    └── medicine_model.dart
 ├── screens/
 │    ├── splash_screen.dart
 │    ├── login_screen.dart
 │    ├── signup_screen.dart
 │    ├── home_screen.dart
 │    ├── add_medicine_screen.dart
 │    ├── calendar_screen.dart
 │    └── medicine_detail_screen.dart

🚀 Getting Started
Prerequisites

Flutter SDK installed

Android Studio / VS Code

Firebase project configured

Run Locally
git clone https://github.com/dumpalashivanjali/Medicine-Prescriptor.git
cd Medicine-Prescriptor
flutter pub get
flutter run

🔮 Future Enhancements

🔔 Medicine reminders & notifications

🧠 OCR-based medicine recognition using camera

☁️ Cloud Firestore medicine storage

👨‍⚕️ Doctor prescription upload

📊 Medicine intake analytics

👴 Elder-friendly accessibility mode

## 🏅 Why This Project Stands Out

- Solves a real-world healthcare problem
- Demonstrates full app lifecycle (Auth → UI → Data)
- Clean Flutter architecture
- Strong scope for AI & OCR integration
- Suitable for healthcare, wellness, and assistive tech domains

🚀 Next High-Value Improvements (Optional but Powerful)

If you want to level this up further, I can help you add:

🔔 Local notifications (medicine reminders)

📷 OCR using ML Kit

☁️ Firestore database integration

🎨 Dark mode & accessibility UI

📊 Medicine adherence analytics

🏆 Hackathon pitch slide deck


👩‍💻 Author

Shivanjali Dumpala
B.Tech Student | Flutter & Full Stack Developer

🔗 GitHub: dumpalashivanjali

📜 License

This project is licensed under the MIT License.
You are free to use, modify, and distribute this project.