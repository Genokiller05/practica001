import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfil_usuario/features/profile/domain/usecase/get_user_profile.dart';
import 'package:perfil_usuario/features/profile/presentation/cubit/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetUserProfile _getUserProfile;

  ProfileCubit(this._getUserProfile) : super(ProfileState.initial());
  
  Future<void> fetchProfile() async {
    try {
      emit(state.copyWith(loading: true));
      final profile = await _getUserProfile.call();
      emit(state.copyWith(profile: profile, loading: false));
    } catch (e) {
      // En un caso real, aquí se manejaría el error de forma más específica.
      emit(state.copyWith(loading: false));
    }
  }
}