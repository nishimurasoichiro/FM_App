// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'items_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ItemImpl _$$ItemImplFromJson(Map<String, dynamic> json) => _$ItemImpl(
  id: json['id'] as String,
  buyerID: (json['buyerID'] as num?)?.toInt(),
  status: (json['status'] as num?)?.toInt(),
  userId: (json['userId'] as num).toInt(),
  name: json['name'] as String,
  price: (json['price'] as num).toInt(),
  explanation: json['explanation'] as String,
  photo: json['photo'] as String,
  itemStatus: (json['itemStatus'] as num).toInt(),
  purchaseDate: (json['purchaseDate'] as num?)?.toInt(),
);

Map<String, dynamic> _$$ItemImplToJson(_$ItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'buyerID': instance.buyerID,
      'status': instance.status,
      'userId': instance.userId,
      'name': instance.name,
      'price': instance.price,
      'explanation': instance.explanation,
      'photo': instance.photo,
      'itemStatus': instance.itemStatus,
      'purchaseDate': instance.purchaseDate,
    };
