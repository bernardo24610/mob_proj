# CV Generator (Flutter)

Mobile Application Development - El-Shorouk Academy.

## Run
```
flutter create .        # generates android/ ios/ folders (keeps lib/ and pubspec.yaml)
flutter pub get
flutter run
```
Android: no extra permissions needed. iOS: none needed for share sheet.

## Structure / ownership
- Peter Emad: models/cv_data.dart, screens/cv_form_screen.dart, widgets/app_text_field.dart
- Peter Ibrahim: screens/cv_preview_screen.dart, widgets/cv_header.dart, widgets/cv_section.dart
- Bernardo: services/*, main.dart, pubspec.yaml

The PDF uses the bundled Amiri font (assets/fonts). Works offline.

## Run without Android Studio
- Browser: `flutter create --platforms=web .` then `flutter run -d chrome` (PDF export downloads the file).
- No local install: push to GitHub, open Actions > Build APK, download the `cv-app-apk` artifact, install on an Android phone.
