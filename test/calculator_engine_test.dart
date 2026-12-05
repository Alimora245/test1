import 'package:calculator/calculator_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late CalculatorEngine engine;

  setUp(() => engine = CalculatorEngine());

  void type(String keys) {
    for (final ch in keys.split('')) {
      switch (ch) {
        case '.':
          engine.inputDecimal();
        case '=':
          engine.equals();
        case '+' || '−' || '×' || '÷':
          engine.setOperator(ch);
        default:
          engine.inputDigit(ch);
      }
    }
  }

  test('starts at 0', () => expect(engine.display, '0'));

  test('adds', () {
    type('12+30=');
    expect(engine.display, '42');
  });

  test('chains operations left to right', () {
    type('2+3×4=');
    expect(engine.display, '20');
  });

  test('shows the pending expression', () {
    type('12+');
    expect(engine.expression, '12 +');
  });

  test('handles decimals without float noise', () {
    type('.1+.2=');
    expect(engine.display, '0.3');
  });

  test('divide by zero shows error, next digit recovers', () {
    type('5÷0=');
    expect(engine.display, CalculatorEngine.errorText);
    type('7');
    expect(engine.display, '7');
  });

  test('changing operator does not compute twice', () {
    type('6+×2=');
    expect(engine.display, '12');
  });

  test('percent of operand', () {
    type('50+10');
    engine.percent();
    engine.equals();
    expect(engine.display, '50.1');
  });

  test('toggle sign and backspace', () {
    type('123');
    engine.toggleSign();
    expect(engine.display, '-123');
    engine.backspace();
    engine.backspace();
    engine.backspace();
    expect(engine.display, '0');
  });

  test('clear resets everything', () {
    type('9×');
    engine.clear();
    expect(engine.display, '0');
    expect(engine.expression, '');
  });

  test('formats large numbers', () {
    expect(CalculatorEngine.format(1e20), '1e+20');
    expect(CalculatorEngine.format(-2.5), '-2.5');
  });
}
