import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fitness_app/features/auth/presentation/profile_setup_screen.dart';
import 'package:fitness_app/features/subscriptions/presentation/pass_purchase_screen.dart';
import 'package:fitness_app/features/gym_discovery/presentation/discover_screen.dart';
import 'package:fitness_app/features/gym_discovery/presentation/gym_detail_page.dart';

void main() {
  testWidgets('ProfileSetupScreen renders form fields and validates',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: ProfileSetupScreen(),
      ),
    );
    await tester.pump();

    expect(find.text('Setup Your Profile'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Select Gender'), findsOneWidget);
    expect(find.text('Age (Years)'), findsOneWidget);
    expect(find.text('Height (in cm)'), findsOneWidget);
    expect(find.text('Weight (in kg)'), findsOneWidget);
    expect(find.text('Blood Group'), findsOneWidget);

    // Scroll to and tap Save & Continue
    final saveButton = find.text('Save & Continue');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pump();

    expect(find.text('Please enter your name'), findsOneWidget);
  });

  testWidgets('PassPurchaseScreen selects plans correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: PassPurchaseScreen(isDarkMode: true),
      ),
    );
    await tester.pump();

    expect(find.text('Get Gym Passes & Credits'), findsOneWidget);
    expect(find.text('Single Day Pass'), findsOneWidget);
    expect(find.text('Hybrid Monthly Pack'), findsOneWidget);
    expect(find.text('Power Pack (Quarterly)'), findsOneWidget);
    expect(find.text('Proceed to Checkout'), findsOneWidget);

    // Tap on Hybrid Monthly Pack
    await tester.tap(find.text('Hybrid Monthly Pack'));
    await tester.pump();

    // Tap Proceed to Checkout
    await tester.tap(find.text('Proceed to Checkout'));
    await tester.pump();

    expect(find.text('Pass Purchased Successfully!'), findsOneWidget);
  });

  testWidgets('DiscoverScreen displays gym listings',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DiscoverScreen(isDarkMode: true),
      ),
    );
    await tester.pump();

    expect(find.text('Discover Gyms'), findsOneWidget);
    expect(find.text('Use Your Current Location'), findsOneWidget);
    expect(find.text('Urban Fitness'), findsOneWidget);
    expect(find.text('FitLife Gym'), findsOneWidget);
    expect(find.text('Iron Core Fitness'), findsOneWidget);
  });

  testWidgets('GymDetailPage renders details and allows review entry',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: GymDetailPage(
          gymName: 'Urban Fitness (Mumbai)',
          gymPrice: '₹120/Visit',
          gymDetails: 'AC, Shower',
          gymRating: '4.5',
          gymImageUrl: 'https://example.com/test.jpg',
          isDarkMode: true,
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Urban Fitness (Mumbai)'), findsWidgets);
    expect(find.text('₹120/Visit'), findsOneWidget);
    expect(find.text('Gym Partner Info & Contact'), findsOneWidget);
    expect(find.text('User Reviews & Feedback'), findsOneWidget);

    // Enter review text
    final reviewField =
        find.widgetWithText(TextField, 'Write your review about this gym...');
    await tester.ensureVisible(reviewField);
    await tester.enterText(reviewField, 'Great equipment and vibe!');

    final sendIcon = find.byIcon(Icons.send);
    await tester.ensureVisible(sendIcon);
    await tester.tap(sendIcon);
    await tester.pump();

    expect(find.text('Great equipment and vibe!'), findsOneWidget);
  });
}
