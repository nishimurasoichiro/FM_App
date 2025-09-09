import 'package:freezed_annotation/freezed_annotation.dart';

part 'users_model.freezed.dart';
part 'users_model.g.dart';

@freezed
class User with _$User {
  const factory User({
    required int id, /// ユーザーid
    required String name, ///ユーザー名
    required String email,  ///メールアドレス
    required String number,  ///電話番号
    required String address,  ///発送先住所
    required int payment,  ///支払い方法
    required int adminflg,  ///菅理者フラグ
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
