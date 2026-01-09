import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'items_model.freezed.dart';
part 'items_model.g.dart';

int? fromJsonInt(dynamic value) {
  if (value is int) return value;
  if (value is double) return value.toInt();
  return null;
}

dynamic toJsonInt(int? value) => value;

@freezed
class Item with _$Item {
  const factory Item({
    required String id,
    String? buyerID,
    int? status,
    required String userId,
    required String name,
    required int price,
    required String explanation,
    required String photo,
    required int itemStatus,
    int? purchaseDate,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);

  factory Item.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;

    return Item.fromJson({
      ...data,
      'id': doc.id,
      'purchaseDate': data['purchaseDate'] is Timestamp
          ? (data['purchaseDate'] as Timestamp).seconds
          : null,
    });
  }
}
