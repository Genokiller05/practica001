import 'package:flutter/material.dart';
import 'package:perfil_usuario/core/theme/app_spacing.dart';
import 'package:perfil_usuario/core/theme/text_styles.dart';

class ProfileStats extends StatelessWidget {
  const ProfileStats({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildStatColumn('Publicaciones', '536'),
        _buildStatColumn('Seguidores', '5790'),
        _buildStatColumn('Seguidos', '10'),
      ],
    );
  }

  Widget _buildStatColumn(String title, String count) {
    return Column(
      children: [
        Text(title, style: statTitleStyle, overflow: TextOverflow.ellipsis, maxLines: 1),
        AppSpacing.verticalSmall,
        Text(count, style: statCountStyle, overflow: TextOverflow.ellipsis, maxLines: 1),
      ],
    );
  }
}
