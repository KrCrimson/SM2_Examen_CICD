class Validator {
  // 1. Validar Email: Retorna true si contiene "@" y "."
  static bool validateEmail(String email) {
    return email.contains('@') && email.contains('.');
  }

  // 2. Seguridad Contraseña: Retorna true si la longitud es mayor a 6 caracteres
  static bool validatePassword(String password) {
    return password.length > 6;
  }

  // 3. Calculadora Descuento: Retorna el precio final calculado
  static double calculateDiscount(double price, double discountPercentage) {
    if (price < 0 || discountPercentage < 0) {
      throw ArgumentError('Price and discount must be non-negative');
    }
    return price - (price * discountPercentage / 100);
  }

  // 4. Rango Válido: Retorna true si está entre 1 y 10 (inclusive)
  static bool validateRange(int number) {
    return number >= 1 && number <= 10;
  }

  // 5. Texto a Mayúsculas: Retorna un texto totalmente capitalizado
  static String capitalizeText(String text) {
    return text.toUpperCase();
  }
}
