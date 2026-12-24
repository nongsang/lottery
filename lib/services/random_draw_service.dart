import 'dart:math';

List<int> randomDraw(
  Random random, {
  int min = 1,
  int max = 45,
  int count = 6,
}) {
  final int total = max - min + 1;

  if (count < 0 || total < count) {
    return List.empty();
  }

  // 부분 피셔-예이츠 셔플
  final List<int> pool = List<int>.generate(total, (index) => index + 1);

  for (int i = 0; i < count; ++i) {
    final pickIndex = i + random.nextInt(total - i);

    final temp = pool[i];
    pool[i] = pool[pickIndex];
    pool[pickIndex] = temp;
  }

  final List<int> pickedNumbers = pool.sublist(0, count)..sort();
  return pickedNumbers;
}
