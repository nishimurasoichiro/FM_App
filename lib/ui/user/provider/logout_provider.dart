import 'package:fm_app/ui/mypage/provider/mypage_userrofile_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../../main.dart';

/// ログアウト用プロバイダー
final logoutProvider = Provider<LogoutProvider>((ref) {
  return LogoutProvider(ref);
});

class LogoutProvider {
  final Ref ref;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  LogoutProvider(this.ref);

  /// ログアウト処理
  Future<void> logout(BuildContext context) async {
    try {
      // 1. Firebase Auth ログアウト
      await _auth.signOut();

      // 2. アプリ内キャッシュの削除（ユーザー情報）
      ref.read(currentUserProvider.notifier).state = null;

      // 3. MyApp() に遷移
      if (!context.mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const MyApp()),
            (route) => false, // 既存の画面を全て破棄
      );
    } catch (e) {
      // エラーがあればログ
      print('ログアウト処理中にエラー: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ログアウトに失敗しました')),
      );
    }
  }
}
