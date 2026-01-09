import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/items_model.dart';
import '../mocdata/items_mock.dart';
import '../firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await uploadMockItems(items);
}

Future<void> uploadMockItems(List<Item> items) async {
  final collection = FirebaseFirestore.instance.collection('items');
  final batch = FirebaseFirestore.instance.batch();

  for (final item in items) {
    final docRef = collection.doc(item.id);

    final timestamp = item.purchaseDate != null
        ? Timestamp.fromMillisecondsSinceEpoch(item.purchaseDate! * 1000)
        : null;

    batch.set(docRef, {
      'buyerID': item.buyerID,
      'status': item.status,
      'userId': item.userId,
      'name': item.name,
      'price': item.price,
      'explanation': item.explanation,
      'photo': item.photo,
      'itemStatus': item.itemStatus,
      'purchaseDate': timestamp,
    });
  }

  try {
    await batch.commit();
    debugPrint('✅ モックデータの一括追加が完了しました！');
  } catch (e, stack) {
    debugPrint('❌ 一括追加中にエラーが発生しました: $e');
    debugPrint('スタックトレース: $stack');
  }
}
