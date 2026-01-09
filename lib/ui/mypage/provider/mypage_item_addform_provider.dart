import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../model/items_model.dart';

class ItemAddFormProvider {
  final String userId;
  final CollectionReference itemsCollection =
  FirebaseFirestore.instance.collection('items');

  ItemAddFormProvider(this.userId);

  String? errorMessage;

  Future<bool> submit({
    required String? name,
    required String? priceText,
    required String? explanation,
    required int? itemStatus,
  }) async {
    // --- 入力バリデーション ---
    if (name == null || name.isEmpty) {
      errorMessage = '商品名を入力してください';
      return false;
    }

    final price = int.tryParse(priceText ?? '');
    if (price == null) {
      errorMessage = '価格を正しく入力してください';
      return false;
    }

    if (explanation == null || explanation.isEmpty) {
      errorMessage = '商品説明を入力してください';
      return false;
    }

    if (itemStatus == null) {
      errorMessage = '商品状態を選択してください';
      return false;
    }

    // --- Firestore に追加 ---
    try {
      final docRef = itemsCollection.doc(); // 自動生成ID
      final newItem = Item(
        id: docRef.id,
        buyerID: null,
        status: 1,
        userId: userId,
        name: name,
        price: price,
        explanation: explanation,
        photo: 'https://placehold.jp/50x50.png',
        itemStatus: itemStatus,
        purchaseDate: null,
      );

      await docRef.set({
        'buyerID': newItem.buyerID,
        'status': newItem.status,
        'userId': newItem.userId,
        'name': newItem.name,
        'price': newItem.price,
        'explanation': newItem.explanation,
        'photo': newItem.photo,
        'itemStatus': newItem.itemStatus,
        'purchaseDate': null,
      });

      errorMessage = null;
      return true;
    } catch (e) {
      errorMessage = 'Firestoreへの登録中にエラーが発生しました';
      return false;
    }
  }
}
