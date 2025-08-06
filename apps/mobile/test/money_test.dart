import 'package:flutter_test/flutter_test.dart';
import 'package:rowan/money.dart';

void main() {
  test('parse', () {
    expect(parseDollarsToCents('65'), 6500);
  });
}
