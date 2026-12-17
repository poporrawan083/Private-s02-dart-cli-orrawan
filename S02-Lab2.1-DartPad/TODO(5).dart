void main() {
  ex5();
}

void ex5() {
  print('--- แบบฝึก 5 ---');
  final provinces = ['ตรัง', 'สงขลา', 'ตรัง', 'นครศรีธรรมราช', 'สงขลา', 'ตรัง'];
  final count = <String, int>{};
  // TODO(5): นับจำนวนรายการต่อจังหวัด
  for (final p in provinces) {
    count[p] = (count[p] ?? 0) + 1;
  }
  print(count);
  print('ตรัง: ${count['ตรัง']}');
}
