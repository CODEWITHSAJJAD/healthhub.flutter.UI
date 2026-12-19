import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthhub_flutter_ui/features/auth/data/mock_auth_api.dart';

import 'support/test_harness.dart';

void main() {
  Future<void> setPhoneSize(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 884);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('login reaches patient dashboard with demo account', (
    tester,
  ) async {
    await setPhoneSize(tester);
    final harness = TestAppHarness();
    await harness.init();
    await tester.pumpWidget(harness.build());
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).first,
      'patient@demo.com',
    );
    await tester.enterText(
      find.byType(TextFormField).last,
      MockAuthApi.demoPassword,
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Health Readiness'), findsOneWidget);
    expect(find.text('AI Symptom Triage'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Best Matches Near You'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Best Matches Near You'), findsOneWidget);
  });

  testWidgets('language toggle switches login screen to Urdu RTL', (
    tester,
  ) async {
    await setPhoneSize(tester);
    final harness = TestAppHarness();
    await harness.init();
    await tester.pumpWidget(harness.build());
    await tester.pumpAndSettle();

    await tester.tap(find.text('اردو'));
    await tester.pumpAndSettle();

    expect(harness.localeViewModel.locale.languageCode, 'ur');
    final directionality = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(directionality.textDirection, TextDirection.rtl);
  });

  testWidgets('doctor signup goes through mandatory profile setup', (
    tester,
  ) async {
    await setPhoneSize(tester);
    final harness = TestAppHarness();
    await harness.init();
    await tester.pumpWidget(harness.build());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Create account'));
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);

    await tester.tap(find.text('Doctor'));
    await tester.pump();

    final signupFields = find.byType(TextFormField);
    await tester.enterText(signupFields.at(0), 'new.doctor@example.com');
    await tester.enterText(signupFields.at(1), '03011234567');
    await tester.enterText(signupFields.at(2), 'Strong@123');
    await tester.enterText(signupFields.at(3), 'Strong@123');

    final createButton = find.widgetWithText(FilledButton, 'Create account');
    await tester.ensureVisible(createButton);
    await tester.tap(createButton);
    await tester.pumpAndSettle();

    expect(find.text('Complete your profile'), findsOneWidget);
    expect(harness.sessionViewModel.needsProfileSetup, isTrue);

    final profileFields = find.byType(TextFormField);
    await tester.enterText(profileFields.at(0), 'Dr. Ayesha Tariq');
    await tester.enterText(profileFields.at(1), '3520212345679');
    await tester.enterText(profileFields.at(2), 'House 12, Street 3, Gulberg');

    await tester.ensureVisible(find.text('Select gender'));
    await tester.pump();
    await tester.tap(find.text('Select gender'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Female'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Select date of birth'));
    await tester.tap(find.text('Select date of birth'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Select province'));
    await tester.tap(find.text('Select province'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Punjab'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Select city'));
    await tester.tap(find.text('Select city'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lahore'));
    await tester.pumpAndSettle();

    final saveButton = find.widgetWithText(FilledButton, 'Save profile');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(harness.sessionViewModel.needsProfileSetup, isFalse);
    expect(
      find.text('The doctor dashboard design is coming next.'),
      findsOneWidget,
    );
  });
}
