// ignore_for_file: unnecessary_const

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lifetimer/features/auth/presentation/sign_up_screen.dart';

void main() {
  group('SignUpScreen Widget', () {
    testWidgets('should display username, email, and password fields',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: SignUpScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Create your account'), findsOneWidget);
      expect(find.text('Start your 1356-day journey'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(3));
      expect(find.text('Username'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
    });

    testWidgets('should show sign up button', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: SignUpScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Sign Up'), findsOneWidget);
    });

    testWidgets('should show sign in link', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: const MaterialApp(
            home: SignUpScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Already have an account?'), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);
    });

    testWidgets('should validate username field', (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: const SignUpScreen(),
            builder: (context, child) => MediaQuery(
              data: const MediaQueryData(size: Size(400, 1200)),
              child: child!,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Find username field
      final usernameField = find.widgetWithText(TextFormField, 'Username');
      await tester.enterText(usernameField, 'ab');
      await tester.pumpAndSettle();

      // Try to submit
      final signUpButton = find.text('Create Account');
      await tester.tap(signUpButton);
      await tester.pumpAndSettle();

      // Should show validation error
      expect(find.text('Username must be at least 3 characters'), findsOneWidget);
    });

    testWidgets('should validate email field', (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: const SignUpScreen(),
            builder: (context, child) => MediaQuery(
              data: const MediaQueryData(size: Size(400, 1200)),
              child: child!,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Find email field
      final emailField = find.widgetWithText(TextFormField, 'Email');
      await tester.enterText(emailField, 'invalid-email');
      await tester.pumpAndSettle();

      // Try to submit
      final signUpButton = find.text('Create Account');
      await tester.tap(signUpButton);
      await tester.pumpAndSettle();

      // Should show validation error
      expect(find.text('Please enter a valid email address'), findsOneWidget);
    });

    testWidgets('should validate password field', (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: const SignUpScreen(),
            builder: (context, child) => MediaQuery(
              data: const MediaQueryData(size: Size(400, 1200)),
              child: child!,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Find password field
      final passwordField = find.widgetWithText(TextFormField, 'Password');
      await tester.enterText(passwordField, '123');
      await tester.pumpAndSettle();

      // Try to submit
      final signUpButton = find.text('Create Account');
      await tester.tap(signUpButton);
      await tester.pumpAndSettle();

      // Should show validation error
      expect(find.text('Password must be at least 6 characters'), findsOneWidget);
    });

    testWidgets('should toggle password visibility',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: const SignUpScreen(),
            builder: (context, child) => MediaQuery(
              data: const MediaQueryData(size: Size(400, 800)), // Smaller height
              child: child!,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Find password visibility toggle button
      final toggleButton = find.byIcon(Icons.visibility_off_outlined);
      expect(toggleButton, findsOneWidget);

      await tester.tap(toggleButton);
      await tester.pumpAndSettle();

      // Should now show visibility icon
      expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    });

    testWidgets('should show email sign up form',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: const SignUpScreen(),
            builder: (context, child) => MediaQuery(
              data: const MediaQueryData(size: Size(400, 1200)), // Taller for form
              child: child!,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Create Account'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(6)); // email, password, confirm, username, height, weight
    });

    testWidgets('should show email sign up form only',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: const SignUpScreen(),
            builder: (context, child) => MediaQuery(
              data: const MediaQueryData(size: Size(400, 1200)),
              child: child!,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Should not have social sign-up buttons
      expect(find.text('Sign up with Google'), findsNothing);
      expect(find.text('Sign up with Apple'), findsNothing);
      expect(find.text('Create Account'), findsOneWidget);
    });
  });
}
