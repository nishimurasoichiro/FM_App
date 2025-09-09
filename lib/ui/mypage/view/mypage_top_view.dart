import 'package:flutter/material.dart';
import 'mypage_item_addform_view.dart';
import 'mypage_top_profile_view.dart';
import 'mypage_top_purchasedproducts.dart';

class MyPageTopView extends StatefulWidget {
  const MyPageTopView({super.key});

  @override
  State<MyPageTopView> createState() => _MyPageTopViewState();
}

class _MyPageTopViewState extends State<MyPageTopView> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    final userId = 2;

    return Padding(
      padding: EdgeInsets.only(top: 8, right: 4, left: 4),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ///プロフィール
            MyPageTopProfileView(
                userId : userId,
            ),
            ///購入商品一覧表示
            MyPageTopPurchaseditemsListView(
              userId : userId,
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>
                        ItemAddForm(
                          userId: userId,
                        )));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightGreen[200],
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.black),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('商品を出品'),
            ),
            // Text('新規出品フォームーボタン'),
          ],
        ),
      ),
    );
  }
}
