import 'package:flutter_test/flutter_test.dart';
import 'package:moviles2/utils/validator.dart';

void main() {
  group('Validator Tests', () {
    // 1. Validar Email
    test('validateEmail returns true for valid email', () {
      expect(Validator.validateEmail('test@example.com'), true);
    });

    test('validateEmail returns false for invalid email', () {
      expect(Validator.validateEmail('invalid-email'), false);
    });

    // 2. Seguridad Contraseña
    test('validatePassword returns true for password > 6 chars', () {
      expect(Validator.validatePassword('1234567'), true);
    });

    test('validatePassword returns false for password <= 6 chars', () {
      expect(Validator.validatePassword('123456'), false);
    });

    // 3. Calculadora Descuento
    test('calculateDiscount calculates correctly', () {
      expect(Validator.calculateDiscount(100, 20), 80);
      expect(Validator.calculateDiscount(200, 50), 100);
    });

    // 4. Rango Válido
    test('validateRange returns true for number between 1 and 10', () {
      expect(Validator.validateRange(1), true);
      expect(Validator.validateRange(5), true);
      expect(Validator.validateRange(10), true);
    });

    test('validateRange returns false for number outside range', () {
      expect(Validator.validateRange(0), false);
      expect(Validator.validateRange(11), false);
    });

    // 5. Texto a Mayúsculas
    test('capitalizeText converts text to uppercase', () {
      expect(Validator.capitalizeText('hello'), 'HELLO');
      expect(Validator.capitalizeText('Flutter'), 'FLUTTER');
    });
  });
}
