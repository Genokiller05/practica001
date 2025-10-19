import 'package:flutter/material.dart';
import 'package:perfil_usuario/core/theme/text_styles.dart';

class ProfileBio extends StatelessWidget {
  final String bio;

  const ProfileBio({super.key, required this.bio});

  @override
  Widget build(BuildContext context) {
    return Text(bio, style: profileBioStyle, textAlign: TextAlign.center);
  }
}
