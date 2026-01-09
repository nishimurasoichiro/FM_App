import 'package:flutter/material.dart';

class AppBer extends StatelessWidget implements PreferredSizeWidget {
  final String? title;

  const AppBer({super.key, this.title});

  @override
  Size get preferredSize => const Size.fromHeight(100);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF00ffff),
      title: Text(
        title ?? 'フリマフリマ', // nullの場合はデフォルトタイトル
        style: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
    );
  }
}
