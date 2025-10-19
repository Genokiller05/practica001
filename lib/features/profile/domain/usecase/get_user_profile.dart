import 'package:perfil_usuario/features/profile/domain/entity/user_profile.dart';

class GetUserProfile {
  Future<UserProfile> call() async {
    // Simula una llamada de red con un retardo de 1 segundo.
    return await Future.delayed(const Duration(seconds: 1), () {
      return UserProfile(
        name: "Diego Solis",
        username: "Miguelito",
        bio: "Flutter Pub Get",
        profilePictureUrl: "assets/images/profile_pic.jpeg"
      );
    });
  }
}
