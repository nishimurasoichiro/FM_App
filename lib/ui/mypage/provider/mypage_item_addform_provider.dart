

import '../../../mocdata/items_mock.dart';
import '../../../model/items_model.dart';

class Item_add_form_provider {
  final int userId;

  Item_add_form_provider(this.userId);

  String? errorMessage;

  Future<bool> submit({
    required String? name,
    required String? priceText,
    required String? explanation,
    required int? itemStatus,
  }) async {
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

    final newId = (items.map((e) => int.parse(e.id)).reduce((a, b) => a > b ? a : b) + 1).toString();

    final newItem = Item(
      id: newId,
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

    items.add(newItem);
    errorMessage = null;
    return true;
  }
}
