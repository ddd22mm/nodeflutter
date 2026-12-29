import 'package:flutter/material.dart';
import 'package:tu_market/models/feed.dart';
import 'package:tu_market/widgets/feed_list_item.dart';
import 'package:get/get.dart';
import 'package:tu_market/screens/feed_form.dart';

class FeedIndex extends StatelessWidget {
  const FeedIndex({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('공대장터')),
      body: ListView.builder(
        itemCount: feedList.length,
        itemBuilder: (context, index) => FeedListItem(feed: feedList[index]),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final Feed? feed = await Get.to(() => const FeedForm());
          if (feed != null) {
            showMessage('${feed.town} ${feed.title}');
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
