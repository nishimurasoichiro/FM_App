import 'package:flutter/material.dart';
import '../../../model/items_model.dart';
import '../../components/item_list_card.dart';
import '../../item/provider/data_input.dart';

class MyPageTopPurchaseditemsListView extends StatefulWidget {
  final int userId;
  const MyPageTopPurchaseditemsListView({super.key, required this.userId});

  @override
  State<MyPageTopPurchaseditemsListView> createState() =>
      _MyPageTopPurchaseditemsListViewState();
}

class _MyPageTopPurchaseditemsListViewState
    extends State<MyPageTopPurchaseditemsListView> {
  final ItemsInput _itemsInput = ItemsInput();
  late Future<List<Item>> _itemsFuture;

  @override
  void initState() {
    super.initState();
    _itemsFuture = _itemsInput.fetchItems('sold', userId: widget.userId);
  }

  @override
  Widget build(BuildContext context) {
    const double containerHeight = 300;

    return Container(
      height: containerHeight,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        border: Border.all(color: Colors.black),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '購入商品一覧',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: FutureBuilder<List<Item>>(
              future: _itemsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return const Center(child: Text('データ取得エラー'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('購入商品はありません'));
                } else {
                  return ItemListCard(items: snapshot.data!);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
