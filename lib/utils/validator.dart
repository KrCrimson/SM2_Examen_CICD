class Validator {
  // Validar Código Alumno: Verifica que el código tenga 8 dígitos numéricos
  static bool validateStudentCode(String code) {
    if (code.length != 8) return false;
    return int.tryParse(code) != null;
  }
}
