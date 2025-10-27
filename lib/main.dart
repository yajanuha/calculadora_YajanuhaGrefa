import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'calculadora_YajanuhaGrefa',
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String userInput = '';
  String result = '0';

  final List<String> buttons = [
    '×',
    '÷',
    '-',
    '⌫',
    '7',
    '8',
    '9',
    'C',
    '4',
    '5',
    '6',
    '+',
    '1',
    '2',
    '3',
    '=',
    '0',
    '.',
    '%',
  ];

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        userInput = '';
        result = '0';
      } else if (value == '⌫') {
        if (userInput.isNotEmpty) {
          userInput = userInput.substring(0, userInput.length - 1);
        }
      } else if (value == '=') {
        _calculateResult();
      } else {
        userInput += value;
      }
    });
  }

  void _calculateResult() {
    if (userInput.isEmpty) return;

    String finalInput = userInput
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAll('%', '/100');

    try {
      Parser p = Parser();
      Expression exp = p.parse(finalInput);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      // Formateamos el resultado para que coincida con los tests
      if (eval % 1 == 0) {
        result = eval.toInt().toString();
      } else {
        result = eval.toStringAsFixed(2);
        // Eliminamos ceros finales innecesarios
        if (result.endsWith('0')) {
          result = result.replaceAll(RegExp(r'0+$'), '');
        }
        if (result.endsWith('.')) {
          result = result.replaceAll(RegExp(r'\.$'), '');
        }
      }
    } catch (e) {
      result = 'Error';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE6F7),
      body: Center(
        child: Container(
          width: 350,
          height: 600,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.7),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.purple.shade200, width: 2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Pantalla
              Container(
                padding: const EdgeInsets.all(20),
                height: 150,
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      userInput,
                      key: const Key('userInput'),
                      style: const TextStyle(
                        fontSize: 28,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      result,
                      key: const Key('resultado'),
                      style: const TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              // Teclado
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: GridView.builder(
                    itemCount: buttons.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                    itemBuilder: (context, index) {
                      final btnText = buttons[index];
                      final isOperator = [
                        '÷',
                        '×',
                        '-',
                        '+',
                        '=',
                        '%',
                      ].contains(btnText);

                      return GestureDetector(
                        key: Key('btn_$btnText'),
                        onTap: () => _onButtonPressed(btnText),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            gradient: isOperator
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFFDA70D6),
                                      Color(0xFFBA55D3),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  )
                                : const LinearGradient(
                                    colors: [
                                      Color(0xFFFADADD),
                                      Color(0xFFF4BBFF),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                offset: const Offset(3, 3),
                                blurRadius: 5,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              btnText,
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: isOperator ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
