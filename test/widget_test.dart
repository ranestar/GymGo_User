import 'package:flutter_test/flutter_test.dart';
import 'package:fitness_app/main.dart';

void main() {
  testWidgets('App smoke test - LoginScreen renders correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    // Verify HYBRID GYM title and get started text
    expect(find.text('HYBRID GYM'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Login Later >'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Continue with Phone Number'), findsOneWidget);

    // Verify phone input toggles when tapping 'Continue with Phone Number'
    await tester.tap(find.text('Continue with Phone Number'));
    await tester.pump();

    expect(find.text('Send OTP & Continue'), findsOneWidget);
  });
}
