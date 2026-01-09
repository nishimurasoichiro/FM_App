import 'package:flutter/material.dart';
import 'package:fm_app/model/items_model.dart';
import 'package:fm_app/ui/components/appbar.dart';
import 'package:fm_app/ui/item/view/item_buy_view.dart';
class ItemDetailView extends StatefulWidget {
  final Item item;

  const ItemDetailView({
    super.key,
    required this.item,
  });

  @override
  State<ItemDetailView> createState() => _ItemDetailViewState();
}

class _ItemDetailViewState extends State<ItemDetailView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBer(title: '商品詳細',),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: <Widget>[
              const Text(
                '商品詳細',
                style: TextStyle(fontSize: 40),
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SizedBox(
                      height: 100,
                      width: 100,
                      child: Container(
                        color: Colors.grey,
                        child: Image.network(
                          widget.item.photo,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image),
                        ),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text('商品名'),
                          const SizedBox(width: 20),
                          Text(widget.item.name),
                        ],
                      ),
                      Row(
                        children: [
                          const Text('価格'),
                          const SizedBox(width: 20),
                          Text('${widget.item.price}円'),
                        ],
                      ),
                    ],
                  )
                ],
              ),
              Column(
                children: [
                  const Text('商品説明'),
                  Container(
                    padding: const EdgeInsets.all(5.0),
                    height: 300,
                    width: 350,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(widget.item.explanation),
                  )
                ],
              ),
              Visibility(
                visible: widget.item.status == 1,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ItemBuy(
                          item: widget.item,
                        ),
                      ),
                    );
                  },
                  child: const Text('購入'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
