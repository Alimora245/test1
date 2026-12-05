import 'package:flutter/material.dart';

import 'calculator_engine.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const CalculatorScreen(),
    );
  }
}

enum _KeyKind { digit, function, operator }

class _CalcKey {
  const _CalcKey(this.label, this.kind, this.onPressed);

  final String label;
  final _KeyKind kind;
  final void Function(CalculatorEngine engine) onPressed;
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorEngine _engine = CalculatorEngine();

  static _CalcKey _digit(String d) =>
      _CalcKey(d, _KeyKind.digit, (e) => e.inputDigit(d));

  static _CalcKey _op(String op) =>
      _CalcKey(op, _KeyKind.operator, (e) => e.setOperator(op));

  static final List<List<_CalcKey>> _rows = [
    [
      _CalcKey('C', _KeyKind.function, (e) => e.clear()),
      _CalcKey('⌫', _KeyKind.function, (e) => e.backspace()),
      _CalcKey('%', _KeyKind.function, (e) => e.percent()),
      _op(CalculatorEngine.divide),
    ],
    [_digit('7'), _digit('8'), _digit('9'), _op(CalculatorEngine.multiply)],
    [_digit('4'), _digit('5'), _digit('6'), _op(CalculatorEngine.subtract)],
    [_digit('1'), _digit('2'), _digit('3'), _op(CalculatorEngine.add)],
    [
      _CalcKey('±', _KeyKind.function, (e) => e.toggleSign()),
      _digit('0'),
      _CalcKey('.', _KeyKind.digit, (e) => e.inputDecimal()),
      _CalcKey('=', _KeyKind.operator, (e) => e.equals()),
    ],
  ];

  void _press(_CalcKey key) {
    setState(() => key.onPressed(_engine));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _engine.expression,
                        key: const Key('expression'),
                        maxLines: 1,
                        style: TextStyle(fontSize: 24, color: colors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 4),
                      // Flexible lets the big number shrink on short screens
                      // (e.g. landscape) instead of overflowing.
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.bottomRight,
                          child: Text(
                            _engine.display,
                            key: const Key('display'),
                            maxLines: 1,
                            style: const TextStyle(fontSize: 64, fontWeight: FontWeight.w300),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 5,
                child: Column(
                  children: [
                    for (final row in _rows)
                      Expanded(
                        child: Row(
                          children: [
                            for (final key in row)
                              Expanded(child: _buildButton(key, colors)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton(_CalcKey key, ColorScheme colors) {
    final (Color background, Color foreground) = switch (key.kind) {
      _KeyKind.digit => (colors.surfaceContainerHighest, colors.onSurface),
      _KeyKind.function => (colors.secondaryContainer, colors.onSecondaryContainer),
      _KeyKind.operator => (colors.primary, colors.onPrimary),
    };

    return Padding(
      padding: const EdgeInsets.all(6),
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          key: Key('key_${key.label}'),
          borderRadius: BorderRadius.circular(20),
          onTap: () => _press(key),
          child: Center(
            child: Text(
              key.label,
              style: TextStyle(fontSize: 28, color: foreground, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ),
    );
  }
}
