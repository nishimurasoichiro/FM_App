import 'package:flutter/material.dart';

import 'package:fm_app/main.dart';
import 'package:fm_app/ui/mypage/provider/mypage_item_addform_provider.dart';

final List<DropdownMenuItem<int>> ItemStatusList = [
  const DropdownMenuItem(value: 1, child: Text('1：傷や汚れが目立つ')),
  const DropdownMenuItem(value: 2, child: Text('2：少し傷や汚れが目立つ')),
  const DropdownMenuItem(value: 3, child: Text('3：普通')),
  const DropdownMenuItem(value: 4, child: Text('4：良い')),
  const DropdownMenuItem(value: 5, child: Text('5：非常に良い')),
];

class ItemAddForm extends StatefulWidget {
  final String userId;

  const ItemAddForm({super.key, required this.userId});

  @override
  State<ItemAddForm> createState() => _ItemAddFormState();
}

class _ItemAddFormState extends State<ItemAddForm> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _explanationController = TextEditingController();
  int? _itemStatus = 3;

  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    final provider = ItemAddFormProvider(widget.userId);

    return Scaffold(
      backgroundColor: Colors.grey[400],
      appBar: AppBar(
        title: const Text('商品を出品する'),
        backgroundColor: const Color(0xFF4c6cb3),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    '商品名',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      hintText: '例：iPhone 14 Pro 128GB',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    '価格',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _priceController,
                    decoration: const InputDecoration(
                      hintText: '例：50000',
                      border: OutlineInputBorder(),
                      prefixText: '¥ ',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    '商品説明',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _explanationController,
                    decoration: const InputDecoration(
                      hintText: '商品の状態や付属品などを記載してください',
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    maxLines: 4,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    '商品状態',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<int>(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                    value: _itemStatus,
                    items: ItemStatusList,
                    onChanged: (value) {
                      setState(() {
                        _itemStatus = value;
                      });
                    },
                  ),
                  const SizedBox(height: 24),
                  if (_errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        _errorMessage!,
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4c6cb3),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () async {
                      final success = await provider.submit(
                        name: _nameController.text,
                        priceText: _priceController.text,
                        explanation: _explanationController.text,
                        itemStatus: _itemStatus,
                      );

                      if (success && mounted) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MyApp(),
                          ),
                        );
                      } else {
                        setState(() {
                          _errorMessage = provider.errorMessage;
                        });
                      }
                    },
                    child: const Text(
                      '出品する',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
