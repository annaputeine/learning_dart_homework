int divide({
  required int a,
  required int b,
}) {
  if (b == 0) {
    throw Exception("Can not divide by zero");
  }
  return a ~/ b;
}
