import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fm_app/ui/components/commponents_mainbuttun.dart';
import 'package:fm_app/ui/user/provider/logout_provider.dart';
import 'package:fm_app/ui/user/view/login_form_view.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class MainAppBer extends ConsumerStatefulWidget implements PreferredSizeWidget {
  const MainAppBer({super.key});

  @override
  ConsumerState<MainAppBer> createState() => _MainAppBerState();

  @override
  Size get preferredSize => const Size.fromHeight(100);
}

class _MainAppBerState extends ConsumerState<MainAppBer> {
  @override
  Widget build(BuildContext context) {
    List<String> tabList = ["商品一覧", "マイページ", "未定"];

    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: const Color(0xFF00ffff),
      title: const Text(
        'フリマフリマ',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      actions: [
        StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            final isLoggedIn = snapshot.hasData;

            return MainBotton(
              label: isLoggedIn ? 'ログアウト' : 'サインイン',
              onPressed: () {
                if (isLoggedIn) {
                  // ログアウト確認ダイアログ
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('ログアウトしますか？'),
                      actions: [
                        TextButton(
                          onPressed: () async {
                            Navigator.of(context).pop(); // ダイアログを閉じる
                            // ログアウト処理
                            await ref.read(logoutProvider).logout(context);
                          },
                          child: const Text('はい'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // 「いいえ」で閉じる
                          },
                          child: const Text('いいえ'),
                        ),
                      ],
                    ),
                  );
                } else {
                  // サインイン画面に遷移
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginTopView(),
                    ),
                  );
                }
              },
            );
          },
        ),
        IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
      ],
      bottom: TabBar(
        onTap: null,
        tabs: [
          Tab(text: tabList[0]),
          Tab(text: tabList[1]),
          Tab(text: tabList[2]),
        ],
      ),
    );
  }
}
