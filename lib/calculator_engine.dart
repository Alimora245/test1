/// Pure calculator logic, kept separate from the UI so it is easy to test.
///
/// Works like a basic pocket calculator: operations are applied left to
/// right as you go (no operator precedence).
class CalculatorEngine {
  static const String errorText = 'Error';
  static const int maxDigits = 15;

  static const String add = '+';
  static const String subtract = '−';
  static const String multiply = '×';
  static const String divide = '÷';

  String _display = '0';
  double? _stored;
  String? _operator;

  /// The next digit replaces the display instead of being appended.
  bool _replaceDisplay = true;

  /// An operator was just pressed and no new operand has been entered yet.
  bool _awaitingOperand = false;

  bool _hasError = false;

  /// The number shown in the main display.
  String get display => _display;

  /// The pending part of the calculation, e.g. `12 +`.
  String get expression =>
      (_stored == null || _operator == null) ? '' : '${format(_stored!)} $_operator';

  void inputDigit(String digit) {
    if (_hasError) clear();
    _awaitingOperand = false;
    if (_replaceDisplay) {
      _display = digit;
      _replaceDisplay = false;
      return;
    }
    if (_digitCount(_display) >= maxDigits) return;
    _display = _display == '0' ? digit : _display + digit;
  }

  void inputDecimal() {
    if (_hasError) clear();
    _awaitingOperand = false;
    if (_replaceDisplay) {
      _display = '0.';
      _replaceDisplay = false;
      return;
    }
    if (!_display.contains('.')) _display += '.';
  }

  void setOperator(String op) {
    if (_hasError) return;
    final current = _currentValue;
    if (_operator != null && !_awaitingOperand) {
      final result = _apply(_stored!, current, _operator!);
      if (result == null) {
        _setError();
        return;
      }
      _stored = result;
      _display = format(result);
    } else if (_operator == null) {
      _stored = current;
    }
    _operator = op;
    _replaceDisplay = true;
    _awaitingOperand = true;
  }

  void equals() {
    if (_hasError || _operator == null) return;
    final result = _apply(_stored!, _currentValue, _operator!);
    _stored = null;
    _operator = null;
    _awaitingOperand = false;
    if (result == null) {
      _setError();
      return;
    }
    _display = format(result);
    _replaceDisplay = true;
  }

  void clear() {
    _display = '0';
    _stored = null;
    _operator = null;
    _replaceDisplay = true;
    _awaitingOperand = false;
    _hasError = false;
  }

  void backspace() {
    if (_hasError) {
      clear();
      return;
    }
    if (_replaceDisplay) return;
    var text = _display.substring(0, _display.length - 1);
    if (text.isEmpty || text == '-') text = '0';
    _display = text;
  }

  void toggleSign() {
    if (_hasError || _display == '0') return;
    _display = _display.startsWith('-') ? _display.substring(1) : '-$_display';
    _awaitingOperand = false;
  }

  void percent() {
    if (_hasError) return;
    _display = format(_currentValue / 100);
    _replaceDisplay = true;
    _awaitingOperand = false;
  }

  double get _currentValue =>
      double.parse(_display.endsWith('.') ? '${_display}0' : _display);

  void _setError() {
    clear();
    _display = errorText;
    _hasError = true;
  }

  static int _digitCount(String text) => text.replaceAll(RegExp(r'[^0-9]'), '').length;

  /// Returns null when the result is not a real number (e.g. divide by zero).
  static double? _apply(double a, double b, String op) {
    final double result;
    switch (op) {
      case add:
        result = a + b;
      case subtract:
        result = a - b;
      case multiply:
        result = a * b;
      case divide:
        if (b == 0) return null;
        result = a / b;
      default:
        throw ArgumentError('Unknown operator: $op');
    }
    return result.isFinite ? result : null;
  }

  /// Formats a number for display: whole numbers without a decimal point,
  /// others rounded to 12 significant digits with trailing zeros removed.
  static String format(double value) {
    if (value == value.truncateToDouble() && value.abs() < 1e15) {
      return value.toInt().toString();
    }
    final parts = value.toStringAsPrecision(12).split('e');
    var mantissa = parts[0];
    if (mantissa.contains('.')) {
      mantissa = mantissa.replaceFirst(RegExp(r'\.?0+$'), '');
    }
    return parts.length > 1 ? '${mantissa}e${parts[1]}' : mantissa;
  }
}
