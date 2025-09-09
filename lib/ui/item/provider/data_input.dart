import 'package:flutter/foundation.dart';
import '../../../mocdata/items_mock.dart';
import '../../../model/items_model.dart';

class ItemsInput {
  Future<List<Item>> fetchItems(String filter, {int? userId}) async {
    try {
      await Future.delayed(const Duration(milliseconds: 200));

      List<Item> filtered;
      switch (filter) {
        case 'active':
          filtered = items.where((item) => item.status == 1).toList();
          break;
        case 'sold':
          if (userId != null) {
            filtered = items
                .where((item) => item.status == 2 && item.userId == userId)
                .toList();
          } else {
            filtered = items.where((item) => item.status == 2).toList();
          }
          break;
        default:
          filtered = items;
      }

      debugPrint('取得したモックデータ一覧($filter, userId=$userId): $filtered');
      return filtered;
    } catch (e, stack) {
      debugPrint('モックデータ取得エラー: $e');
      debugPrint('スタックトレース: $stack');
      return [];
    }
  }
}
