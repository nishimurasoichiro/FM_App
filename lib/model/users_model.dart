import 'package:freezed_annotation/freezed_annotation.dart';

part 'users_model.freezed.dart';
part 'users_model.g.dart';

@freezed
class User with _$User {
  const factory User({
    required String uid,          // Firebase Auth uid
    required String name,         // ユーザー名
    required String email,        // メールアドレス

    String? number,               // 電話番号（任意）
    String? address,              // 住所（任意）

    required int payment,         // 支払い方法
    required int adminflg,         // 管理者フラグ

    @JsonKey(name: 'createdAt')
    required DateTime createdAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) =>
      _$UserFromJson(json);
}
