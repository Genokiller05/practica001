import 'package:equatable/equatable.dart';
import 'package:perfil_usuario/features/profile/domain/entity/user_profile.dart';

class ProfileState extends Equatable {
  final UserProfile? profile;
  final bool loading;

  const ProfileState({this.profile, this.loading = false});

  factory ProfileState.initial() => const ProfileState();

  ProfileState copyWith({
    UserProfile? profile,
    bool? loading,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      loading: loading ?? this.loading,
    );
  }

  @override
  List<Object?> get props => [profile, loading];
}
