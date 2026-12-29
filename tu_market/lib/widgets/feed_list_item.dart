import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tu_market/models/feed.dart';
import 'package:tu_market/screens/feed_show.dart';

class FeedListItem extends StatelessWidget {
  final Feed feed;
  const FeedListItem({super.key, required this.feed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.to(() => FeedShow(feed: feed)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.purple.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.shopping_cart, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    feed.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '${feed.town} · ${feed.price == 0 ? '나눔' : '${feed.price}원'}',
                    style: const TextStyle(fontSize: 12),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '관심 ${feed.likes}',
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '상태: ${feed.condition}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LectureListItem extends StatelessWidget {
  final Lecture lecture;
  const LectureListItem({super.key, required this.lecture});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          SizedBox(
            width: 56,
            child: Text(
              '${lecture.hour}시',
              style: const TextStyle(fontSize: 20),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(lecture.name, style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 4),
                Text(
                  lecture.room,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
