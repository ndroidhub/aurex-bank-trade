# Aurex Bank & Trade — Buyer Documentation

**Studio:** NdroidHub Studio (`ndroidhub@tuta.io`)  
**Package:** `com.ndroidhub.aurex_bank_trade`  
**Total Screens:** 200 AAA Screens (100 Mobile Flutter 3.x + 100 Widescreen `1440×900` Desktop React/Tailwind + Figma)

## 1. Setup & Prerequisites
- Flutter `>=3.10.0`, Dart `>=3.0.0`
- Node.js `>=18.0.0` for `react_tailwind_kit/`

## 2. Configuration
Run Flutter:
```bash
flutter pub get
flutter run
```
Run React + Tailwind Desktop Kit:
```bash
cd react_tailwind_kit
npm install
npm run dev
```

## 3. Android `applicationId` & iOS `PRODUCT_BUNDLE_IDENTIFIER`
- Update `android/app/build.gradle` `applicationId "com.yourcompany.aurex"`
- Update `ios/Runner.xcodeproj/project.pbxproj` `PRODUCT_BUNDLE_IDENTIFIER`

## 4. Launcher Icons
Place your `1024×1024` icon in `assets/icon/` and run `flutter_launcher_icons`.

## 5. Theme Customization (Dark Default + Light Mode)
Edit `lib/theme/aurex_theme.dart` and `react_tailwind_kit/tailwind.config.js` to customize `#FF2A6D`, `#07080D`, and `#F6F7FB`.

## 6. Android JKS & iOS IPA Release Signing
```bash
keytool -genkey -v -keystore aurex-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias aurex
flutter build appbundle --release
flutter build ipa --release
```
