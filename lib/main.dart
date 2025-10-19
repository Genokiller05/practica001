import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfil_usuario/core/di/injector.dart';
import 'package:perfil_usuario/core/theme/app_theme.dart';
import 'package:perfil_usuario/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:perfil_usuario/features/profile/presentation/pages/profile_page.dart';

void main() {
  // Asegura que los bindings de Flutter estén inicializados.
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa el inyector de dependencias antes de correr la app.
  setupInjector();

  // Corre la aplicación.
  runApp(const MyApp());
}

// Widget principal de la aplicación.
class MyApp extends StatelessWidget {
  // Constructor constante.
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Oculta el banner de depuración.
      debugShowCheckedModeBanner: false,

      // Título de la aplicación.
      title: 'Perfil de Usuario',

      // Tema de la aplicación, usando Material 3 y un color semilla personalizado.
      theme: AppTheme.theme,

      // La página de inicio de la aplicación.
      home: BlocProvider(
        // Crea y provee el ProfileCubit a la página de perfil.
        // Resuelve la instancia de ProfileCubit usando el inyector de dependencias (get_it).
        // Llama a fetchProfile() para cargar los datos del perfil al iniciar.
        create: (context) => getIt<ProfileCubit>()..fetchProfile(),
        child: ProfilePage(),
      ),
    );
  }
}
