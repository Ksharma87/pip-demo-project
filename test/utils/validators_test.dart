import 'package:e_commerce_app/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';
 // Change to your actual path

void main() {
  group('Validators - Email Tests', () {

    test('isValidEmail returns true for valid email formats', () {
      expect(Validators.isValidEmail('test@example.com'), isTrue);
      expect(Validators.isValidEmail('user.name@domain.co'), isTrue);
      expect(Validators.isValidEmail('my-email@sub.domain.org'), isTrue);
      // Testing the .trim() logic
      expect(Validators.isValidEmail('  spaced@email.com  '), isTrue);
    });

    test('isValidEmail returns false for invalid email formats', () {
      expect(Validators.isValidEmail('plainaddress'), isFalse);
      expect(Validators.isValidEmail('@missing-username.com'), isFalse);
      expect(Validators.isValidEmail('username@.com'), isFalse);
      expect(Validators.isValidEmail('username@domain..com'), isFalse);
      expect(Validators.isValidEmail(''), isFalse);
    });

    test('isEmailEmpty returns true when email is NOT empty', () {
      expect(Validators.isEmailEmpty('user@email.com'), isTrue);
      expect(Validators.isEmailEmpty(' a '), isTrue);
    });

    test('isEmailEmpty returns false when email IS empty or just whitespace', () {
      expect(Validators.isEmailEmpty(''), isFalse);
      expect(Validators.isEmailEmpty('   '), isFalse);
    });
  });
}