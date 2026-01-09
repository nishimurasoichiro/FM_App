import 'package:flutter/material.dart';
import 'package:fm_app/main.dart';
import 'package:fm_app/ui/components/appbar.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../model/items_model.dart';
import '../provider/item_buy_view_provider.dart';

class ItemBuy extends ConsumerStatefulWidget {
  final Item item;

  const ItemBuy({super.key, required this.item});

  @override
  ConsumerState<ItemBuy> createState() => _ItemBuyState();
}

const List<String> payment = <String>['コンビニ払い', 'コンビニ決済', 'キャリア決済', '代金引換'];

class _ItemBuyState extends ConsumerState<ItemBuy> {
  final TextEditingController _controller = TextEditingController();
  String isSelectedValue = payment.first;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBer(title: '商品購入',),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: <Widget>[
              const Text('購入ページ', style: TextStyle(fontSize: 40)),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SizedBox(
                      height: 100,
                      width: 100,
                      child: Container(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(widget.item.photo),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Column(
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
                  ),
                ],
              ),
              Container(
                margin: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: <Widget>[
                    const Text('購入者情報'),
                    Container(
                      margin: const EdgeInsets.all(8.0),
                      height: 50,
                      width: 350,
                      child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          labelText: '住所',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (address) {},
                      ),
                    ),
                    const Text('支払い方法'),
                    Container(
                      margin: const EdgeInsets.all(8.0),
                      height: 50,
                      child: DropdownButton<String>(
                        items: payment
                            .map(
                              (String value) => DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              ),
                            )
                            .toList(),
                        value: isSelectedValue,
                        onChanged: (String? value) {
                          setState(() {
                            isSelectedValue = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                child: const Text('購入する'),
                onPressed: () async {
                  try {
                    await ref
                        .read(purchaseProvider)
                        .purchaseItem(widget.item.id);
                    if (context.mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MyApp()),
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text('購入エラー: $e')));
                      debugPrint('購入エラー: $e');
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
