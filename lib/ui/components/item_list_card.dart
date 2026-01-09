import 'package:flutter/material.dart';
import '../../model/items_model.dart';
import '../item/view/item_detail_view.dart';

class ItemListCard extends StatelessWidget {
  final List<Item> items;

  const ItemListCard({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        return Card(
          color: Color(0xFFafeeee),
          child: Column(
            children: [
              ListTile(
                leading: Container(
                  color: Colors.grey,
                  height: 70,
                  width: 70,
                  child: Image.network(
                    item.photo,
                    width: 40,
                    height: 40,
                    fit: BoxFit.contain,
                  ),
                ),
                title: Text(item.name),
                subtitle: Text('${item.price}円'),
                trailing: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ItemDetailView(
                          item : item,
                        ),
                      ),
                    );
                  },
                  child: const Text('詳細'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
