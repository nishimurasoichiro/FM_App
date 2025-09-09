import 'package:flutter/material.dart';
import 'package:fm_app/ui/item/view/top_view.dart';

class MainAppBer extends StatelessWidget implements PreferredSizeWidget {
  const MainAppBer({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(100);

  @override
  Widget build(BuildContext context) {
    List<String> tabList = ["商品一覧", "マイページ", "未定"];

    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: const Color(0xFF4c6cb3),
      title: const Text(
        'フリマフリマ',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      actions: [
        ///サインイン/サインアウトボタン
        // IconButton(icon: Icon(Icons.search), onPressed: () {}),
        TextButton(
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                builder: (context) => SininFormView()
                ));
          },
          child: Text('サインイン', style: TextStyle(color: Colors.black)),
        ),

        ///メニューボタン
        IconButton(icon: Icon(Icons.more_vert), onPressed: () {}),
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
