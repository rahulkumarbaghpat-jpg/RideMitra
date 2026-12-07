# RideMitra Android MVP (starter)

This is the first Flutter UI starter for RideMitra: Ola-style local ride booking + BlaBlaCar-style intercity carpooling. It includes Hindi/English switching, vehicle choice, Cash/UPI choice, basic booking forms, carpool trip form, and profile preview.

## Important status
This is a **working UI prototype**, not a production ride-hailing service. It does not yet create real bookings, match drivers, track GPS, collect payments, authenticate users, or provide an admin dashboard. The app clearly labels demo actions.

## Requirements
- Flutter SDK (stable)
- Android Studio with Android SDK
- A Firebase project (needed for the next backend phase)

## Run
1. Install Flutter and Android Studio.
2. Extract this project and open a terminal in the extracted folder.
3. Generate the Android/iOS platform scaffolding:
   ```bash
   flutter create .
   ```
4. Fetch packages and run:
   ```bash
   flutter pub get
   flutter run
   ```
5. To build a debug APK:
   ```bash
   flutter build apk --debug
   ```
   Output: `build/app/outputs/flutter-apk/app-debug.apk`

## Firebase setup (next phase)
1. Create a Firebase project at https://console.firebase.google.com/
2. Add an Android app using package name `com.example.ridemitra` (or change the Android applicationId consistently).
3. Install FlutterFire CLI and run `flutterfire configure`.
4. Add generated `firebase_options.dart`, initialize Firebase in `main()`, and enable Phone Authentication + Cloud Firestore.
5. Add Firestore collections: `users`, `drivers`, `ride_requests`, `carpool_trips`, `bookings`, `payments`, `support_tickets`.

Firebase packages are included in `pubspec.yaml`, but Firebase is not initialized until project credentials are generated.

## Suggested release phases
- Phase 1: Phone OTP, user/driver profiles, Firebase data model and admin roles.
- Phase 2: Driver availability, ride request matching, trip search and booking lifecycle.
- Phase 3: Google Maps, live location, notifications, safety/SOS.
- Phase 4: UPI payment gateway integration, commission, admin web dashboard, testing and Play Store release.

## Safety and compliance
Before a public Uttar Pradesh launch, complete driver KYC, vehicle/document verification, insurance and permit checks as applicable, privacy policy, terms, grievance/support process, payment-provider onboarding, and applicable transport/licensing requirements. Do not launch live rides until operational and legal checks are complete.
