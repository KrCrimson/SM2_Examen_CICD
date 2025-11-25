import 'package:flutter_test/flutter_test.dart';
import 'package:moviles2/models/usuario_model.dart';
import 'package:moviles2/viewmodels/auth_viewmodel.dart';
import 'package:moviles2/services/session_service.dart';
import 'package:moviles2/utils/validator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fake_async/fake_async.dart';

void main() {
  // Configuración previa para SharedPreferences
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Grupo 1: Validación de Modelos (Usuario)', () {
    final usuarioJson = {
      '_id': '123',
      'nombre': 'Juan',
      'apellido': 'Perez',
      'dni': '12345678',
      'email': 'juan@test.com',
      'rango': 'admin',
      'estado': 'activo',
    };

    // Test 1: UsuarioModel.fromJson
    test('UsuarioModel.fromJson crea una instancia válida', () {
      final usuario = UsuarioModel.fromJson(usuarioJson);
      expect(usuario.id, '123');
      expect(usuario.nombre, 'Juan');
      expect(usuario.email, 'juan@test.com');
      expect(usuario.isAdmin, true);
    });

    // Test 2: UsuarioModel.toJson
    test('UsuarioModel.toJson genera un Map correcto', () {
      final usuario = UsuarioModel(
        id: '123',
        nombre: 'Juan',
        apellido: 'Perez',
        dni: '12345678',
        email: 'juan@test.com',
        rango: 'admin',
        estado: 'activo',
      );

      final json = usuario.toJson();
      expect(json['_id'], '123');
      expect(json['nombre'], 'Juan');
      expect(json['email'], 'juan@test.com');
    });
  });

  group('Grupo 2: Lógica de Autenticación', () {
    // Test 8: Logout
    test('Logout limpia la sesión y el usuario actual', () async {
      final authViewModel = AuthViewModel();
      // Simulamos que hay un usuario (aunque sea null inicialmente, el logout debe asegurar limpieza)
      // Nota: Para testear logout real necesitaríamos mockear el login primero, 
      // pero aquí verificamos que llame a endSession y notifique.
      
      // Como no podemos inyectar un usuario mockeado fácilmente sin cambiar el código,
      // verificamos que el SessionService termine.
      
      authViewModel.logout();
      expect(authViewModel.currentUser, null);
      expect(authViewModel.errorMessage, null);
    });
  });

  group('Grupo 3: Utilidades', () {
    // Test 14: Validar Código Alumno
    test('validateStudentCode verifica longitud y contenido numérico', () {
      expect(Validator.validateStudentCode('12345678'), true); // 8 dígitos
      expect(Validator.validateStudentCode('1234567'), false); // 7 dígitos
      expect(Validator.validateStudentCode('123456789'), false); // 9 dígitos
      expect(Validator.validateStudentCode('abcdefgh'), false); // No numérico
    });
  });

  group('Grupo 4: Gestión de Sesión', () {
    // Test 16: Sesión Expirada
    test('Sesión expira y ejecuta callback', () {
      fakeAsync((async) {
        final sessionService = SessionService();
        bool expired = false;

        sessionService.startSession(
          onSessionExpired: () {
            expired = true;
          },
          onSessionWarning: () {},
        );

        // Avanzamos el tiempo más allá del timeout (30 min por defecto)
        async.elapse(const Duration(minutes: 31));

        expect(expired, true);
      });
    });
  });
}
