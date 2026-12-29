import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:tu_market/models/feed.dart';
import 'package:tu_market/screens/feed_form.dart';

Future<void> openForm(
  WidgetTester tester,
  void Function(Feed?) onReturn,
) async {
  await tester.pumpWidget(
    GetMaterialApp(
      home: Scaffold(
        body: FilledButton(
          onPressed: () async {
            final feed = await Get.to<Feed>(() => const FeedForm());
            onReturn(feed);
          },
          child: const Text('글쓰기 열기'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('글쓰기 열기'));
  await tester.pumpAndSettle();
}

Future<void> fillField(WidgetTester tester, String label, String value) async {
  final field = find.byWidgetPredicate(
    (widget) => widget is TextField && widget.decoration?.labelText == label,
  );
  await tester.ensureVisible(field);
  await tester.enterText(field, value);
}

Future<void> saveForm(WidgetTester tester) async {
  await tester.ensureVisible(find.text('저장'));
  await tester.tap(find.text('저장'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => Get.testMode = true);
  tearDown(() => Get.reset());

  testWidgets('빈 제목, 문자 가격, 음수 가격은 화면을 닫지 않고 안내한다', (tester) async {
    var returned = false;
    await openForm(tester, (_) => returned = true);
    await saveForm(tester);
    expect(find.text('제목을 입력하세요.'), findsOneWidget);
    expect(find.byType(FeedForm), findsOneWidget);

    await fillField(tester, '제목', '계산기');
    for (final price in ['문자', '-100']) {
      await fillField(tester, '가격', price);
      await saveForm(tester);
      expect(find.text('가격은 0 이상의 정수로 입력하세요.'), findsOneWidget);
      expect(find.byType(FeedForm), findsOneWidget);
      expect(returned, isFalse);
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('저장하지 않고 뒤로 가면 null을 반환하고 안내를 띄우지 않는다', (tester) async {
    var returned = false;
    Feed? result;
    await openForm(tester, (feed) {
      returned = true;
      result = feed;
    });
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(returned, isTrue);
    expect(result, isNull);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('0원과 입력한 동네, 여러 줄 내용, 상태를 반환한다', (tester) async {
    Feed? result;
    await openForm(tester, (feed) => result = feed);
    await fillField(tester, '제목', '  계산기  ');
    await fillField(tester, '가격', '0');
    await fillField(tester, '동네', '배곧동');
    await fillField(tester, '상태', '거의 새것');
    await fillField(tester, '내용', '첫 번째 줄\n두 번째 줄');
    await saveForm(tester);
    expect(find.byType(FeedForm), findsNothing);
    expect(result?.title, '계산기');
    expect(result?.price, 0);
    expect(result?.town, '배곧동');
    expect(result?.condition, '거의 새것');
    expect(result?.content, '첫 번째 줄\n두 번째 줄');
    expect(result?.likes, 0);
  });
}
