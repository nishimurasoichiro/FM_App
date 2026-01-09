import 'package:flutter/material.dart';
import 'package:fm_app/ui/debug/provider/item_testdata_provider.dart';
import 'package:fm_app/ui/mypage/provider/mypage_userrofile_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'mypage_item_addform_view.dart';
import 'mypage_top_profile_view.dart';
import 'mypage_top_purchasedproducts.dart';

class MyPageTopView extends ConsumerStatefulWidget {
  const MyPageTopView({super.key});

  @override
  ConsumerState<MyPageTopView> createState() => _MyPageTopViewState();
}

class _MyPageTopViewState extends ConsumerState<MyPageTopView> {
  @override
  void initState() {
    super.initState();
    // ユーザー情報をページロード時に取得
    ref.read(currentUserProvider.notifier).fetchUser();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);

    if (user == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final userId = user.uid; // Firebase Auth uid

    return Padding(
      padding: const EdgeInsets.only(top: 8, right: 4, left: 4),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            /// プロフィール
            const MyPageTopProfileView(),

            /// 購入商品一覧表示
            MyPageTopPurchaseditemsListView(
              userId: userId,
            ),

            /// 商品を出品
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ItemAddForm(
                      userId: userId,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFafeeee),
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.black),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('商品を出品'),
            ),
            // ElevatedButton(
            //   onPressed: () async {
            //     try {
            //       final provider = ItemTestDataProvider();
            //       await provider.addTestItems();
            //
            //       ScaffoldMessenger.of(context).showSnackBar(
            //         const SnackBar(content: Text('テストデータを20件追加しました')),
            //       );
            //     } catch (e) {
            //       ScaffoldMessenger.of(context).showSnackBar(
            //         const SnackBar(content: Text('テストデータ追加に失敗しました')),
            //       );
            //     }
            //   },
            //   child: const Text('テストデータを追加'),
            // ),
          ],
        ),
      ),
    );
  }
}
