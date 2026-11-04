import 'package:flutter_test/flutter_test.dart';
import 'package:fitness_app/main.dart';

void main() {
  testWidgets('App smoke test - LoginScreen renders correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('GymGo Login / Signup'), findsOneWidget);
    expect(find.text('Welcome!'), findsOneWidget);
    expect(find.text('Login Later >'), findsOneWidget);
    expect(find.text('Sign in with Google'), findsOneWidget);
    expect(find.text('Send OTP'), findsOneWidget);
  });
}
