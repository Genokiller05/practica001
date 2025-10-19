import 'package:flutter/material.dart';
import 'package:perfil_usuario/core/theme/app_spacing.dart';
import 'package:perfil_usuario/core/theme/text_styles.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String username;

  const ProfileHeader({super.key, required this.name, required this.username});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(name, style: profileNameStyle),
        AppSpacing.verticalSmall,
        Text(username, style: profileUsernameStyle),
      ],
    );
  }
}
