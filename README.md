# Flutter Authentication Project 🔐

A comprehensive Flutter authentication system featuring multi-method login (Google & Email). This project demonstrates a robust implementation of user identity management with a focus on clean UI and state management.

🚀 Key Features
Dual Authentication Methods: Support for secure Email/Password and Google Sign-In.
Modern Auth Flow: Includes dedicated screens for Splash, Login, and Registration.
Persistent Login: Maintains user session using Firebase Authentication.
Loading State Handling: Implements a custom loading_dialog.dart for a smooth UX during network requests.
Splash Screen Logic: Managed by splash_screen_controller.dart to direct users based on auth status.

🛠 Tech Stack
Framework: Flutter & Dart.
Backend: Firebase Authentication.
State Management: GetX (Controllers & Services).
Architecture: Feature-based Clean Architecture.

📂 Project Structure
lib/features/auth/services: Centralized auth_api_services.dart for API/Firebase calls.
lib/features/auth/views: UI screens for login, registration, and splash.
lib/widgets: Reusable components used across the authentication flow.

⚙️ Getting Started
Connect this project to your Firebase Console.
Add your google-services.json (Android) or GoogleService-Info.plist (iOS).
Enable Email/Password and Google providers in Firebase Auth settings.
Run flutter pub get and launch the app.
