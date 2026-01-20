import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app_fancy_clock/core/utils/prime_utils.dart';

void main() {
  group('PrimeUtils', () {
    test('detects prime numbers correctly', () {
      expect(PrimeUtils.isPrime(2), true);
      expect(PrimeUtils.isPrime(17), true);
      expect(PrimeUtils.isPrime(18), false);
    });

    test('returns false for numbers < 2', () {
      expect(PrimeUtils.isPrime(0), false);
      expect(PrimeUtils.isPrime(1), false);
    });
  });
}
