import 'package:flutter/material.dart';
import 'package:fm_app/ui/mypage/provider/mypage_userrofile_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class MyPageTopProfileView extends ConsumerStatefulWidget {
  const MyPageTopProfileView({super.key});

  @override
  ConsumerState<MyPageTopProfileView> createState() =>
      _MyPageTopProfileViewState();
}

class _MyPageTopProfileViewState extends ConsumerState<MyPageTopProfileView> {
  bool _isUserIdVisible = false;

  @override
  void initState() {
    super.initState();
    // ページロード時にユーザー情報を取得
    ref.read(currentUserProvider.notifier).fetchUser();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);

    if (user == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'マイプロフィール',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _buildUserIdRow(user.uid.toString()),
          _buildProfileRow('ユーザー名', user.name),
          _buildProfileRow('メールアドレス', user.email),
          _buildProfileRow('電話番号', user.number ?? '未登録'),
          _buildProfileRow('住所', user.address ?? '未登録'),

          const SizedBox(height: 8),
          Align(
            alignment: Alignment.bottomRight,
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('プロフィールを編集'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserIdRow(String userId) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFafeeee),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.black),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 120,
              child: const Text(
                'ユーザーID: ',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text(_isUserIdVisible ? userId : '---------'),
              ),
            ),
            SizedBox(
              width: 24,
              height: 24,
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: Icon(
                  _isUserIdVisible ? Icons.visibility_off : Icons.visibility,
                  size: 20,
                ),
                onPressed: () =>
                    setState(() => _isUserIdVisible = !_isUserIdVisible),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildProfileRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
        decoration: BoxDecoration(
          color: const Color(0xFFafeeee),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.black),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 120,
              child: Text(
                '$label:',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text(value),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
