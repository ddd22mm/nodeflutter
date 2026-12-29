import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tu_market/models/feed.dart';

class FeedForm extends StatefulWidget {
  const FeedForm({super.key});
  @override
  State<FeedForm> createState() => _FeedFormState();
}

class _FeedFormState extends State<FeedForm> {
  final titleInput = TextEditingController();
  final priceInput = TextEditingController();
  final townInput = TextEditingController();
  final contentInput = TextEditingController();
  final conditionInput = TextEditingController(text: '거의 새것');

  @override
  void dispose() {
    titleInput.dispose();
    priceInput.dispose();
    townInput.dispose();
    contentInput.dispose();
    conditionInput.dispose();
    super.dispose();
  }

  void save() {
    final title = titleInput.text.trim();
    final price = int.tryParse(priceInput.text.trim());
    if (title.isEmpty) {
      showMessage('제목을 입력하세요.');
      return; // 여기서 끝낸다
    }
    if (price == null || price < 0) {
      showMessage('가격은 0 이상의 정수로 입력하세요.');
      return;
    }
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    Get.back(
      result: Feed(
        title: title,
        town: townInput.text.trim(),
        price: price,
        content: contentInput.text,
        likes: 0,
        condition: conditionInput.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('글쓰기')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: titleInput,
            decoration: const InputDecoration(labelText: '제목'),
          ),
          TextField(
            controller: priceInput,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: '가격'),
          ),
          TextField(
            controller: townInput,
            decoration: const InputDecoration(labelText: '동네'),
          ),
          TextField(
            controller: conditionInput,
            decoration: const InputDecoration(labelText: '상태'),
          ),
          TextField(
            controller: contentInput,
            maxLines: 5,
            decoration: const InputDecoration(labelText: '내용'),
          ),
          const SizedBox(height: 24),
          FilledButton(onPressed: save, child: const Text('저장')),
        ],
      ),
    );
  }
}

void showMessage(String message) {
  final messenger = ScaffoldMessenger.of(Get.context!);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(SnackBar(content: Text(message)));
}
