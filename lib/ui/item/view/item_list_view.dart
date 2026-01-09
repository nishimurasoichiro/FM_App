import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fm_app/model/items_model.dart';
import 'package:fm_app/ui/item/provider/data_input.dart';

import '../../components/item_list_card.dart';

class ItemListView extends StatelessWidget {
  final ItemsInput _itemsInput = ItemsInput();

  ItemListView({super.key});

  @override
  Widget build(BuildContext context) {

    final currentUser = FirebaseAuth.instance.currentUser;
    final uid = currentUser?.uid;

    final itemsFuture = _itemsInput.fetchItems('active', userId: uid);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [

          Container(
            decoration: BoxDecoration(
                color: Color(0xFF1e90ff)
            ),
            height: 600,
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: FutureBuilder<List<Item>>(
                future: itemsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return const Center(child: Text('データ取得エラー'));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('データが存在しません'));
                  } else {
                    final items = snapshot.data!;
                    return ItemListCard(items: items);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
