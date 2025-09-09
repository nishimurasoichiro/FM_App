import 'package:flutter/material.dart';
import 'package:fm_app/model/users_model.dart';
import 'package:fm_app/mocdata/users_mock.dart';

class MyPageTopProfileView extends StatefulWidget {
  final int userId;
  const MyPageTopProfileView({super.key, required this.userId});

  @override
  State<MyPageTopProfileView> createState() => _MyPageTopProfileViewState();
}

class _MyPageTopProfileViewState extends State<MyPageTopProfileView> {
  late User _user;
  bool _isUserIdVisible = false;

  @override
  void initState() {
    super.initState();
    _user = users.firstWhere((u) => u.id == widget.userId);
  }

  Widget _buildUserIdRow() {
    const double totalWidth = 250;
    const double keyFlex = 1;
    const double valueFlex = 2;
    const double rowHeight = 40;

    final double keyWidth = totalWidth * keyFlex / (keyFlex + valueFlex);
    final double valueWidth = totalWidth * valueFlex / (keyFlex + valueFlex);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Container(
        height: rowHeight,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.grey[400],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: keyWidth,
              child: const FittedBox(
                alignment: Alignment.centerLeft,
                fit: BoxFit.scaleDown,
                child: Text(
                  'ユーザーID:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: valueWidth - 30,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text(
                  _isUserIdVisible ? '${_user.id}' : '---------',
                  style: const TextStyle(color: Colors.black87),
                ),
              ),
            ),
            IconButton(
              icon: Icon(
                _isUserIdVisible ? Icons.visibility_off : Icons.visibility,
                size: 20,
              ),
              onPressed: () {
                setState(() {
                  _isUserIdVisible = !_isUserIdVisible;
                });
              },
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileRow(String key, String value) {
    const double totalWidth = 250;
    const double keyFlex = 1;
    const double valueFlex = 2;
    const double rowHeight = 40;

    final double keyWidth = totalWidth * keyFlex / (keyFlex + valueFlex);
    final double valueWidth = totalWidth * valueFlex / (keyFlex + valueFlex);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Container(
        height: rowHeight,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.grey[400],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: keyWidth,
              child: FittedBox(
                alignment: Alignment.centerLeft,
                fit: BoxFit.scaleDown,
                child: Text(
                  '$key:',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: valueWidth,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text(
                  value,
                  style: const TextStyle(color: Colors.black87),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        border: Border.all(color: Colors.black),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'マイプロフィール',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          _buildUserIdRow(),
          _buildProfileRow('ユーザー名', _user.name),
          _buildProfileRow('メールアドレス', _user.email),
          _buildProfileRow('電話番号', _user.number),
          _buildProfileRow('住所', _user.address),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.bottomRight,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightGreen[200],
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.black),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('プロフィールを編集'),
            ),
          ),
        ],
      ),
    );
  }
}
