import 'package:fm_app/ui/mypage/provider/mypage_userrofile_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

final authProvider = Provider<AuthProvider>((ref) {
  return AuthProvider(ref);
});

/// 実体クラス
class AuthProvider {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Ref _ref; // Riverpod の Ref を受け取る

  AuthProvider(this._ref);

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    String? phone,
    String? address,
  }) async {
    // Firebase Auth にユーザー作成
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final uid = credential.user!.uid;

    // Firestore にユーザー情報保存
    await _firestore.collection('users').doc(uid).set({
      'name': name,
      'email': email,
      'phone': phone,      // null OK
      'address': address,  // null OK
      'payment': 0,
      'adminFlg': 0,
      'createdAt': FieldValue.serverTimestamp(),
    });

    // ✅ サインアップ成功後に currentUserProvider をリセットして最新情報を取得
    _ref.read(currentUserProvider.notifier).state = null;
    await _ref.read(currentUserProvider.notifier).fetchUser();
  }
}
