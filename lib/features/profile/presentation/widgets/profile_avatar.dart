
import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final String imageUrl;

  const ProfileAvatar({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundImage: AssetImage(imageUrl),
        ),
        const Positioned(
          bottom: 0,
          right: 0,
          child: Icon(Icons.verified, color: Colors.white, size: 30),
        ),
      ],
    );
  }
}
