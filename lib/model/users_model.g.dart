// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
  uid: json['uid'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  number: json['number'] as String?,
  address: json['address'] as String?,
  payment: (json['payment'] as num).toInt(),
  adminflg: (json['adminflg'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'name': instance.name,
      'email': instance.email,
      'number': instance.number,
      'address': instance.address,
      'payment': instance.payment,
      'adminflg': instance.adminflg,
      'createdAt': instance.createdAt.toIso8601String(),
    };
