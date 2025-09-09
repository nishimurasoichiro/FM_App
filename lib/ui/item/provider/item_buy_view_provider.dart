import 'package:flutter/cupertino.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../mocdata/items_mock.dart';

final purchaseProvider = Provider<PurchaseService>((ref) => PurchaseService());

class PurchaseService {
  Future<void> purchaseItem(String itemId) async {
    const int userId = 2;

    final index = items.indexWhere((item) => item.id == itemId);
    if (index == -1) {
      debugPrint('該当の商品が見つかりません: $itemId');
      return;
    }

    final updatedItem = items[index].copyWith(
      status: 2,
      buyerID: userId,
      purchaseDate: DateTime.now().millisecondsSinceEpoch ~/ 1000,
    );

    items[index] = updatedItem;

    debugPrint('ユーザーID: $userId');
    debugPrint('購入処理完了: $updatedItem');
  }
}
