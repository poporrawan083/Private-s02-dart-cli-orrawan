void main() {
  ex6();
}

void ex6() {
  print('--- แบบฝึก 6 ---');
  final shopA = {'มังคุด', 'สะตอ', 'เงาะ'};
  final shopB = {'มังคุด', 'สะตอ', 'ลองกอง'};
  // TODO(6): Set operations
  print(shopA.intersection(shopB));
  print(shopA.union(shopB).length);
  print(shopA.contains('ลองกอง'));
}
