import 'package:flutter/material.dart';
import 'package:tu_market/screens/feed_index.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
} // stful이 만들어 준 그대로

class _HomeState extends State<Home> {
  int tabIndex = 0; // 지금 고른 탭. 0이 홈
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabIndex == 0
          ? const FeedIndex()
          : const Center(child: Text('마이페이지')),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tabIndex,
        onDestinationSelected: (index) => setState(() => tabIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: '홈'),
          NavigationDestination(icon: Icon(Icons.face), label: '김태은'),
        ],
      ),
    );
  }
}
