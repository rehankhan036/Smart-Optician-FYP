# Smart Optician

A mobile and web based online optical store.

## Run the web app locally

Prerequisites: install the Flutter SDK with web support and Google Chrome. This repository does not include Firebase web configuration. Before running the app, configure the Firebase project and generate `lib/firebase/firebase_options.dart` with FlutterFire CLI:

```sh
dart pub global activate flutterfire_cli
flutterfire configure
```

Select the existing `smart-optician` Firebase project and enable its web app. The generated web configuration is required for Firebase Authentication, Cloud Firestore, Cloud Storage, and Cloud Messaging to work in the browser.

From the repository root, run:

```sh
flutter pub get
flutter build web
flutter run -d chrome
```

Chat audio recording, the in-app browser, and Stripe checkout use mobile-only plugins and are not available in the browser; browser fallbacks are provided where these features are reached. Native builds retain their existing plugin implementations.

## Photos
![Preview](/1.png)