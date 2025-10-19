import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:perfil_usuario/features/profile/domain/entity/user_profile.dart';
import 'package:perfil_usuario/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:perfil_usuario/features/profile/presentation/cubit/profile_state.dart';
import 'package:perfil_usuario/features/profile/presentation/pages/profile_page.dart';
import 'package:bloc_test/bloc_test.dart';

// Mock de ProfileCubit para usar en las pruebas.
class MockProfileCubit extends MockCubit<ProfileState>
    implements ProfileCubit {}

void main() {
  // Grupo de pruebas para el widget ProfilePage.
  group('ProfilePage', () {
    // Instancia del mock de ProfileCubit.
    late MockProfileCubit mockProfileCubit;

    // Configuración inicial para cada prueba.
    setUp(() {
      // Inicializa el mock de ProfileCubit antes de cada prueba.
      mockProfileCubit = MockProfileCubit();
    });

    // Prueba para verificar que se muestran los datos del perfil cuando el estado es exitoso.
    testWidgets('should display profile data when state is success', (
      WidgetTester tester,
    ) async {
      // given (dado)
      // Define un perfil de usuario de ejemplo.
      final userProfile = UserProfile(
        name: 'Jane Doe',
        username: '@janedoe',
        bio: 'Flutter Developer Extraordinaire',
        profilePictureUrl: 'https://via.placeholder.com/150',
      );

      // Configura el mock para que emita el estado de éxito con el perfil de usuario.
      when(
        () => mockProfileCubit.state,
      ).thenReturn(ProfileState(profile: userProfile, loading: false));

      // when (cuando)
      // Renderiza el widget ProfilePage con el mock de ProfileCubit.
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<ProfileCubit>(
            create: (_) => mockProfileCubit,
            child: ProfilePage(),
          ),
        ),
      );

      // then (entonces)
      // Verifica que se encuentran los textos con los datos del perfil.
      expect(find.text('Jane Doe'), findsOneWidget);
      expect(find.text('@janedoe'), findsOneWidget);
      expect(find.text('Flutter Developer Extraordinaire'), findsOneWidget);
    });

    // Prueba para verificar que se muestra un indicador de carga cuando el estado es de carga.
    testWidgets('should display loading indicator when state is loading', (
      WidgetTester tester,
    ) async {
      // given (dado)
      // Configura el mock para que emita el estado de carga.
      when(
        () => mockProfileCubit.state,
      ).thenReturn(const ProfileState(loading: true));

      // when (cuando)
      // Renderiza el widget ProfilePage con el mock de ProfileCubit.
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<ProfileCubit>(
            create: (_) => mockProfileCubit,
            child: ProfilePage(),
          ),
        ),
      );

      // then (entonces)
      // Verifica que se encuentra el indicador de progreso circular.
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}
