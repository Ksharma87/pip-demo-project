import 'package:e_commerce_app/features/auth/data/auth_services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

// Create Mocks
class MockFirebaseAuth extends Mock implements FirebaseAuth {}
class MockGoogleSignIn extends Mock implements GoogleSignIn {}
class MockUserCredential extends Mock implements UserCredential {}
class MockUser extends Mock implements User {}

void main() {
  late AuthService authService;
  late MockFirebaseAuth mockAuth;
  late MockGoogleSignIn mockGoogle;

  setUp(() {
    mockAuth = MockFirebaseAuth();
    mockGoogle = MockGoogleSignIn();
    authService = AuthService();
  });

  group('Email Sign In', () {
    const testEmail = 'test@example.com';
    const testPass = 'password123';

    test('returns User when signInWithEmailAndPassword succeeds', () async {
      final mockCredential = MockUserCredential();
      final mockUser = MockUser();

      // Arrange
      when(() => mockCredential.user).thenReturn(mockUser);
      when(() => mockAuth.signInWithEmailAndPassword(
        email: testEmail,
        password: testPass,
      )).thenAnswer((_) async => mockCredential);

      // Act
      final result = await authService.signIn(testEmail, testPass);

      // Assert
      expect(result, isNotNull);
      expect(result, equals(mockUser));
      verify(() => mockAuth.signInWithEmailAndPassword(
          email: testEmail, password: testPass)).called(1);
    });

    test('returns null when FirebaseAuthException occurs', () async {
      // Arrange
      when(() => mockAuth.signInWithEmailAndPassword(
        email: testEmail,
        password: testPass,
      )).thenThrow(FirebaseAuthException(code: 'user-not-found'));

      // Act
      final result = await authService.signIn(testEmail, testPass);

      // Assert
      expect(result, isNull);
    });
  });

  group('Sign Out', () {
    test('calls signOut on both Firebase and Google', () async {
      // Arrange
      when(() => mockAuth.signOut()).thenAnswer((_) async => {});
      when(() => mockGoogle.signOut()).thenAnswer((_) async => null);

      // Act
      await authService.signOut();

      // Assert
      verify(() => mockAuth.signOut()).called(1);
      verify(() => mockGoogle.signOut()).called(1);
    });
  });
}