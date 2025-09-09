import 'package:flutter/material.dart';
import 'package:fm_app/ui/components/appbar.dart';
import 'package:fm_app/ui/item/view/item_list_view.dart';

class ItemPageTopView extends StatefulWidget {
  const ItemPageTopView({super.key});

  @override
  State<ItemPageTopView> createState() => _ItemPageTopViewState();
}

class _ItemPageTopViewState extends State<ItemPageTopView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Column(
              children: [
                Center(
                  child: Container(
                    color: Colors.blue,
                    height: 100,
                    width: 350,
                    child: const Text('サインイン'),
                  ),
                ),
                ItemListView(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
