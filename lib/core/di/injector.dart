import 'package:get_it/get_it.dart';
import 'package:perfil_usuario/features/profile/domain/usecase/get_user_profile.dart';
import 'package:perfil_usuario/features/profile/presentation/cubit/profile_cubit.dart';

final getIt = GetIt.instance;

void setupInjector() {
  // Registra el caso de uso GetUserProfile como un singleton.
  // Esto significa que habrá una única instancia de GetUserProfile en toda la app.
  getIt.registerLazySingleton(() => GetUserProfile());

  // Registra ProfileCubit como una factory.
  // Esto significa que se creará una nueva instancia de ProfileCubit cada vez que se solicite.
  // Es útil para asegurar que el estado del Cubit esté aislado y no se comparta
  // entre diferentes partes de la UI que podrían usarlo.
  getIt.registerFactory(() => ProfileCubit(getIt()));
}