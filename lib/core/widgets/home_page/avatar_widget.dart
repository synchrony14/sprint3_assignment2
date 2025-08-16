import 'package:flutter/material.dart';

class AvatarWidget extends StatelessWidget {
  const AvatarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 65,
      child: Center(
        child: const FlutterLogo(size: 85),
      ),
    );
  }
}