import 'package:flutter/material.dart';
import 'package:fm_app/model/items_model.dart';
import 'package:fm_app/ui/item/provider/data_input.dart';

import '../../components/item_list_card.dart';

class ItemListView extends StatefulWidget {
  const ItemListView({super.key});

  @override
  State<ItemListView> createState() => _ItemListViewState();
}

class _ItemListViewState extends State<ItemListView> {
  final ItemsInput _itemsInput = ItemsInput();
  late Future<List<Item>> _itemsFuture;

  @override
  void initState() {
    super.initState();
    _itemsFuture = _itemsInput.fetchItems('active');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          SizedBox(
            height: 500,
            child: FutureBuilder<List<Item>>(
              future: _itemsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return const Center(child: Text('データ取得エラー'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('データが存在しません'));
                } else {
                  List<Item> items = snapshot.data!;
                  return ItemListCard(items: items);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
