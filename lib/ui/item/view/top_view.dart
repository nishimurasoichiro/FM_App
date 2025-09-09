import 'package:flutter/material.dart';
import 'package:fm_app/ui/item/view/item_list_view.dart';

class SininFormView extends StatefulWidget {
  const SininFormView({super.key});

  @override
  State<SininFormView> createState() => _SininFormViewState();
}

class _SininFormViewState extends State<SininFormView> {
  @override
  Widget build(BuildContext context) {
    return Padding(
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
                  child: const Text('検索欄未実装'),
                ),
              ),
              ItemListView(),
            ],
          ),
        ],
      ),
    );
  }
}
