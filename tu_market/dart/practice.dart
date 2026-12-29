// 콘솔 출력으로 결과를 확인하는 Dart 문법 실습 파일입니다.
// ignore_for_file: avoid_print

// 클래스: 물품 하나

class Feed {
  final String title;
  final int price;
  final String? town;

  const Feed({
    required this.title, // final은 반드시 값을 넣어야 한다
    required this.price,
    this.town, // town는 안 넣어도 된다.
  });

  String summary() => '$title $price원';
  bool isFree() => price == 0;
}

// 상속
class SaleFood extends Feed {
  final int discount;

  const SaleFood({
    required super.title, // super는 부모 클래스의 생성자를 부른다
    required super.price,
    required this.discount,
  });

  @override
  String summary() => '$title ${price - discount}원 (할인)';
}

void main() {
  // 파일 실행
  print('안녕하세요');

  //변수
  var count = 3; // 바꿀 수 있다
  final name = '공대장터'; // 다른 값을 다시 넣지 못한다
  const maxPrice = 100000; // final과 같고, 코드를 쓸 때 이미 아는 값만
  count = count + 1; // 된다
  // name = '다른 이름'; // 오류. 빨간 줄을 봤으면 이 줄은 지운다
  print(count);
  print('$name · 최대 가격 $maxPrice원');

  //타입
  int price = 15000; // 정수
  double rate = 0.1; // 소수
  String title = '계산기'; // 글자
  bool liked = false; // 참, 거짓
  var count1 = 3; // 적지 않으면 Dart가 알아서 int로 본다
  print('$title $price원 · 할인율 $rate · 관심 $liked · 수량 $count1');
  //count = '세 개'; // 오류: int 자리에 글자. 확인하고 지운다

  // null
  String town = '정왕동'; // 반드시 값이 있다
  String? town2; // 없을 수 있다 (null)
  print(town);
  print(town2 ?? '동네 없음'); // 없으면 뒤의 값을 쓴다

  // 문자열 안에 값 넣기
  final title1 = '키보드';
  final price1 = 20000;
  print('$title1 $price1원'); // 키보드 20000원
  print('할인가 ${price1 - 500}원'); // 할인가 19500원

  // 실습1
  final productName = '마우스';
  final productPrice = 12000;
  print('$productName $productPrice원');
  print('할인가 ${(productPrice * 0.9).round()}원');

  // 조건문
  final price3 = 0;
  if (price3 == 0) {
    // == 는 같은지 비교, = 는 넣기
    print('나눔');
  } else {
    print('$price3원');
  }
  // 한 줄로: 조건 ? 맞을 때 : 아닐 때
  print(price3 == 0 ? '나눔' : '$price3원');

  // List와 for
  final prices = [5000, 20000, 3000];
  print(prices[0]); // 5000
  print(prices.length); // 3

  for (final price in prices) {
    print('$price원');
  }

  // 함수
  int total(List<int> prices) {
    var sum = 0;
    for (final price in prices) {
      sum += price;
    }
    return sum;
  }

  bool isCheap(int price) => price < 10000;
  print('합계 ${total(prices)}원');
  print('5000원은 저렴한가요? ${isCheap(5000)}');

  // List에서 골라내기
  final cheap = prices.where((price) => price < 10000);
  print(cheap.length); // 2

  final labels = prices.map((price) => '$price원').toList();
  print(labels); // ['5000원', '20000원', '3000원']

  // 클래스 써 보기
  final feed = Feed(title: '텀블러', price: 5000);
  print(feed.summary()); // 텀블러 5000원

  final list = [
    Feed(title: '텀블러', price: 5000, town: '정왕동'),
    Feed(title: '키보드', price: 20000),
    Feed(title: '마우스', price: 35000, town: '정왕동'),
    Feed(title: '모니터', price: 0),
  ];
  print(list[1].title); // 키보드

  print(list.where((feed) => feed.price > 30000).length); // 1

  // 실습 더 해보기
  // 1. 가격이 가장 높은 물품의 가격을 출력
  int maxPrice1 = 0;
  for (final feed in list) {
    if (feed.price > maxPrice1) {
      maxPrice1 = feed.price;
    }
  }
  print(maxPrice1);

  // 2. 가격이 0원인 물품의 개수를 출력
  print(list.where((feed) => feed.isFree()).length); // 1

  // 3. 물품 제목만 모은 List를 만들기
  final List<String> listtitles = list.map((feed) => feed.title).toList();
  print(listtitles);

  // 4. 가격 오름차순 정렬
  list.sort((a, b) => a.price.compareTo(b.price));
  print(list.map((feed) => feed.summary()).toList());
  // final 배열인데 정렬이 되는 이유 : final은 배열 자체를 바꾸지 못한다는 뜻이지,
  // 배열 안의 값들을 바꾸는 것은 가능하다.
}
