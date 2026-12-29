import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tu_market/models/feed.dart';

class FeedShow extends StatefulWidget {
  final Feed feed;
  const FeedShow({super.key, required this.feed});
  @override
  State<FeedShow> createState() => _FeedShowState();
}

class _FeedShowState extends State<FeedShow> {
  bool liked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.feed.title)),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 240,
            color: Colors.purple.shade100,
            child: const Icon(Icons.shopping_cart, size: 80),
          ),
          const SizedBox(height: 16),
          Text(
            widget.feed.town,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            widget.feed.price == 0 ? '나눔' : '${widget.feed.price}원',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(widget.feed.content),
          const SizedBox(height: 8),
          Text('상태: ${widget.feed.condition}'),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Get.to(() => TownShow(town: widget.feed.town)),
            child: const Text('거래 장소 보기'),
          ),
          const SizedBox(height: 12),
          FilledButton(onPressed: () => Get.back(), child: const Text('목록으로')),
          const SizedBox(height: 80),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            liked = !liked;
          });
          Get.snackbar(
            '관심',
            liked ? '담았습니다' : '취소했습니다',
            snackPosition: SnackPosition.BOTTOM,
          );
        },
        child: Icon(liked ? Icons.favorite : Icons.favorite_border),
      ),
    );
  }
}

class TownShow extends StatelessWidget {
  final String town;
  const TownShow({super.key, required this.town});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(town)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.place),
            const SizedBox(width: 8),
            Expanded(
              child: Text('$town에서 만나요', style: const TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
