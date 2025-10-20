String rupiah(int n) {
  final s = n.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    final rem = s.length - i;
    b.write(s[i]);
    if (rem > 1 && rem % 3 == 1) b.write('.');
  }
  return b.toString();
}
