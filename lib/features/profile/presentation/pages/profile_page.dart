import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfil_usuario/core/theme/app_spacing.dart';
import 'package:perfil_usuario/core/theme/app_theme.dart';
import 'package:perfil_usuario/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:perfil_usuario/features/profile/presentation/cubit/profile_state.dart';
import 'package:perfil_usuario/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:perfil_usuario/features/profile/presentation/widgets/profile_bio.dart';
import 'package:perfil_usuario/features/profile/presentation/widgets/profile_header.dart';
import 'package:perfil_usuario/features/profile/presentation/widgets/profile_stats.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.profile == null) {
            return const Center(
              child: Text('No se pudo cargar el perfil.'),
            );
          }

          final profile = state.profile!;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Card(
                elevation: 8,
                shape: AppTheme.profileCardShape,
                margin: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: AppTheme.profileCardDecoration,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          ProfileAvatar(imageUrl: profile.profilePictureUrl),
                          AppSpacing.verticalMedium,
                          ProfileHeader(name: profile.name, username: profile.username),
                          AppSpacing.verticalMedium,
                          ProfileBio(bio: profile.bio),
                          AppSpacing.verticalLarge,
                          const ProfileStats(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}