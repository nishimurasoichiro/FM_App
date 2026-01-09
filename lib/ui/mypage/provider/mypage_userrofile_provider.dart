import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../model/users_model.dart';

final currentUserProvider =
StateNotifierProvider<CurrentUserNotifier, User?>(
      (ref) => CurrentUserNotifier(),
);

class CurrentUserNotifier extends StateNotifier<User?> {
  CurrentUserNotifier() : super(null);

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final fb.FirebaseAuth _auth = fb.FirebaseAuth.instance;

  /// Firestoreからユーザー情報を取得
  Future<void> fetchUser() async {
    if (state != null) return; // すでに取得済みなら再取得しない

    try {
      final fbUser = _auth.currentUser;
      if (fbUser == null) return;

      final doc = await _firestore.collection('users').doc(fbUser.uid).get();
      if (!doc.exists) return;

      final data = doc.data()!;

      state = User(
        uid: fbUser.uid, // ← ここが uid
        name: data['name'] ?? '未登録',
        email: data['email'] ?? fbUser.email ?? '未登録',
        number: data['phone'] as String?, // null可能
        address: data['address'] as String?, // null可能
        payment: (data['payment'] as int?) ?? 0,
        adminflg: (data['adminFlg'] as int?) ?? 0,
        createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      );
    } catch (e) {
      print('Firestoreデータ取得エラー: $e');
    }
  }
}
