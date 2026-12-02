// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility that Flutter provides. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_optician/main.dart';
import 'package:smart_optician/ui/splash_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    const MethodChannel('plugins.flutter.io/google_fonts')
        .setMockMethodCallHandler((MethodCall methodCall) async => null);
  });

  testWidgets('web startup renders Smart Optician without exceptions',
      (WidgetTester tester) async {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'test-api-key',
        appId: '1:123456789:web:test',
        messagingSenderId: '123456789',
        projectId: 'smart-optician-test',
      ),
    );

    await tester.pumpWidget(
      const MyApp(home: SplashScreen(skipStartupEffects: true)),
    );
    await tester.pump(const Duration(seconds: 3));

    expect(find.text('Smart Optician'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Login'), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });
}
