import 'package:flutter/material.dart';

class AppBer extends StatelessWidget implements PreferredSizeWidget {
  const AppBer({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(100);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF4c6cb3),
      title: const Text('フリマフリマ'),
    );
  }
}
