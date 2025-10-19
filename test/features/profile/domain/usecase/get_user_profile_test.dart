import 'package:flutter_test/flutter_test.dart';
import 'package:perfil_usuario/features/profile/domain/entity/user_profile.dart';
import 'package:perfil_usuario/features/profile/domain/usecase/get_user_profile.dart';

void main() {
  // Grupo de pruebas para el caso de uso GetUserProfile.
  group('GetUserProfile', () {
    // Instancia del caso de uso que se va a probar.
    late GetUserProfile getUserProfile;

    // Configuración inicial para cada prueba.
    setUp(() {
      // Inicializa el caso de uso antes de cada prueba.
      getUserProfile = GetUserProfile();
    });

    // Prueba para verificar que el caso de uso retorna un UserProfile con datos correctos.
    test('should return a UserProfile with correct data', () async {
      // given (dado)
      // No se necesita ninguna configuración previa para esta prueba.

      // when (cuando)
      // Llama al método call() del caso de uso para obtener el perfil de usuario.
      final result = await getUserProfile.call();

      // then (entonces)
      // Verifica que el resultado es una instancia de UserProfile.
      expect(result, isA<UserProfile>());

      // Verifica que los campos del perfil de usuario tienen los valores esperados.
      expect(result.name, 'Diego Solis');
      expect(result.username, 'Miguelito');
      expect(result.bio, 'Flutter Pub Get');
    });
  });
}
