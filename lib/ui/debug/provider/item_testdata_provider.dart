import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';



///テストデータ追加用のプロバイダー

class ItemTestDataProvider {
  final CollectionReference itemsCollection =
  FirebaseFirestore.instance.collection('items');


  Future<void> addTestItems() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception('ログインユーザーが存在しません');
    }

    final userId = user.uid;
    final random = Random();

    final batch = FirebaseFirestore.instance.batch();

    for (int i = 0; i < 20; i++) {
      final docRef = itemsCollection.doc();

      final price = 100 + random.nextInt(999999 - 100 + 1);

      batch.set(docRef, {
        'buyerID': null,
        'status': 1,
        'userId': userId,
        'name': 'テスト商品-2 ${i + 1}',
        'price': price,
        'explanation': 'これはテスト用に自動生成された商品です（${i + 1}）',
        'photo': 'https://placehold.jp/50x50.png',
        'itemStatus': 1,
        'purchaseDate': null,
      });
    }

    await batch.commit();
  }
}
