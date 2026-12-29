class Feed {
  final String title;
  final String town;
  final int price;
  final String content;
  final int likes;
  final String condition;
  const Feed({
    required this.title,
    required this.town,
    required this.price,
    required this.content,
    required this.likes,
    required this.condition,
  });
}

const feedList = [
  Feed(
    title: '공학용 계산기',
    town: '정왕동',
    price: 15000,
    content: '한 학기 썼어요.',
    likes: 3,
    condition: '거의 새것',
  ),
  Feed(
    title: '아두이노 키트',
    town: '배곧동',
    price: 25000,
    content: '과제 끝나서 팝니다.',
    likes: 5,
    condition: '사용감 있음',
  ),
  Feed(
    title: '물리학 교재',
    town: '정왕동',
    price: 12000,
    content: '필기 조금 있어요.',
    likes: 2,
    condition: '필기 있음',
  ),
  Feed(
    title: '전자회로 실험 키트',
    town: '정왕동',
    price: 30000,
    content: '한 번 사용했어요.',
    likes: 1,
    condition: '거의 새것',
  ),
  Feed(
    title: 'C언어 교재',
    town: '배곧동',
    price: 0,
    content: '무료로 드립니다.',
    likes: 4,
    condition: '사용감 있음',
  ),
];

class Lecture {
  final String name;
  final String room;
  final int hour;

  const Lecture({required this.name, required this.room, required this.hour});
}

const lectureList = [
  Lecture(name: '자료구조', room: 'E동 301호', hour: 9),
  Lecture(name: '선형대수', room: 'A동 205호', hour: 11),
  Lecture(name: '일반물리', room: 'B동 110호', hour: 13),
  Lecture(name: '영어회화', room: 'C동 402호', hour: 15),
  Lecture(name: '현장프로젝트', room: 'E동 415호', hour: 16),
];
