import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final purchaseProvider = Provider<PurchaseService>((ref) => PurchaseService());

class PurchaseService {
  final CollectionReference itemsCollection =
  FirebaseFirestore.instance.collection('items');

  Future<void> purchaseItem(String itemId) async {
    // ログイン中のユーザーUIDを取得
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      debugPrint('購入処理エラー: ユーザーがログインしていません');
      return;
    }
    final String userId = currentUser.uid; // String型のユーザーID

    final docRef = itemsCollection.doc(itemId);

    try {
      final docSnapshot = await docRef.get();

      if (!docSnapshot.exists) {
        debugPrint('該当の商品が見つかりません: $itemId');
        return;
      }

      await docRef.update({
        'status': 2,
        'buyerID': userId,       // ログイン中のUIDをセット
        'purchaseDate': Timestamp.now(),
      });

      debugPrint('ユーザーID: $userId');
      debugPrint('購入処理完了: $itemId');
    } catch (e, stack) {
      debugPrint('Firestore購入処理エラー: $e');
      debugPrint('スタックトレース: $stack');
    }
  }
}
