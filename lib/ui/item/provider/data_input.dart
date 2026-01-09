import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../../../model/items_model.dart';

class ItemsInput {
  final CollectionReference itemsCollection =
  FirebaseFirestore.instance.collection('items');


  Future<List<Item>> fetchItems(String filter, {String? userId}) async {
    try {
      Query query = itemsCollection;

      // フィルタリング
      switch (filter) {
        case 'active':
          query = query
              .where('status', isEqualTo: 1);
          break;
        case 'sold':
          query = query
              .where('status', isEqualTo: 2)
              .where('buyerID', isEqualTo: userId);
          break;
        default:
        // 全件取得
          break;
      }

      // クエリ実行
      final snapshot = await query.get();

      // Firestore ドキュメント → Item 型に変換
      final itemList = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return Item(
          id: doc.id,
          buyerID: data['buyerID'],
          status: data['status'] ?? 1,
          userId: data['userId'] ?? 0,
          name: data['name'] ?? '',
          price: data['price'] ?? 0,
          explanation: data['explanation'] ?? '',
          photo: data['photo'] ?? '',
          itemStatus: data['itemStatus'] ?? 0,
          purchaseDate: data['purchaseDate'] != null
              ? (data['purchaseDate'] as Timestamp).seconds
              : null,
        );
      }).toList();

      return itemList;
    } catch (e, stack) {
      debugPrint('Firestoreデータ取得エラー: $e');
      debugPrint('スタックトレース: $stack');
      return [];
    }
  }
}
