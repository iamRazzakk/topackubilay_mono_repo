import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/utils/validators.dart';

void main() {
  test('required', () {
    expect(Validators.required(null), 'This field is required');
    expect(Validators.required('  ', 'Title'), 'Title is required');
    expect(Validators.required('x'), isNull);
  });

  test('email', () {
    expect(Validators.email(''), 'Email is required');
    expect(Validators.email(null), 'Email is required');
    for (final bad in ['abc', 'a@b', 'a@b.c', 'a b@c.com', '@c.com']) {
      expect(Validators.email(bad), 'Enter a valid email address', reason: bad);
    }
    expect(Validators.email(' john.doe@example.be '), isNull);
  });

  test('password', () {
    expect(Validators.password(null), 'Password is required');
    expect(Validators.password('1234567'), 'Use at least 8 characters');
    expect(Validators.password('12345678'), isNull);
    expect(Validators.password('a' * 128), isNull);
    expect(Validators.password('a' * 129), 'Use at most 128 characters');
  });

  test('confirmPassword', () {
    expect(Validators.confirmPassword('', 'secret12'), 'Confirm your password');
    expect(Validators.confirmPassword('other', 'secret12'), 'Passwords do not match');
    expect(Validators.confirmPassword('secret12', 'secret12'), isNull);
  });

  test('fullName', () {
    expect(Validators.fullName(' '), 'Full name is required');
    expect(Validators.fullName('A'), 'Enter your full name');
    expect(Validators.fullName('Al'), isNull);
    expect(Validators.fullName('a' * 121), 'Use at most 120 characters');
  });

  test('vat', () {
    expect(Validators.vat(''), 'Corporate VAT is required');
    expect(Validators.vat('BE0123456789'), isNull);
    expect(Validators.vat('be 0876.543.210'), isNull);
    expect(Validators.vat('0123456789'), startsWith('Enter a valid VAT number'));
    expect(Validators.vat('BE12'), startsWith('Enter a valid VAT number'));
  });

  test('phone', () {
    expect(Validators.phone(''), isNull);
    expect(Validators.phone('', isRequired: true), 'Phone number is required');
    expect(Validators.phone('+32 470 12 34 56'), isNull);
    expect(Validators.phone('(02) 123-4567'), isNull);
    expect(Validators.phone('abc'), 'Enter a valid phone number');
    expect(Validators.phone('123'), 'Enter a valid phone number');
  });

  test('number', () {
    expect(Validators.number(''), 'Value is required');
    expect(Validators.number('', isRequired: false), isNull);
    expect(Validators.number('abc'), 'Enter a number');
    expect(Validators.number('12,5'), isNull);
    expect(Validators.number('-1', label: 'Price'), 'Price must be at least 0');
    expect(Validators.number('0.5', label: 'Hours', min: 1), 'Hours must be at least 1');
    expect(Validators.number('0.1', min: 0.25), 'Value must be at least 0.25');
    expect(Validators.number('101', label: 'Rate', max: 100), 'Rate must be at most 100');
    expect(Validators.number('5', max: 2.5), 'Value must be at most 2.50');
    expect(Validators.number('100', max: 100), isNull);
  });

  test('otp', () {
    expect(Validators.otp('123456'), isNull);
    expect(Validators.otp(' 123456 '), isNull);
    expect(Validators.otp('12345'), 'Enter the 6-digit code');
    expect(Validators.otp('12345a'), 'Enter the 6-digit code');
    expect(Validators.otp(null), 'Enter the 6-digit code');
  });

  test('parseNumber', () {
    expect(Validators.parseNumber('12,5'), 12.5);
    expect(Validators.parseNumber(' 3 '), 3);
    expect(Validators.parseNumber('x'), isNull);
    expect(Validators.parseNumber(null), isNull);
  });
}
