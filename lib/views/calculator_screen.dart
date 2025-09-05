import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();

  static Widget _buildButton({
    String? text,
    Color color = Colors.white,
    Color textColor = Colors.black,
    VoidCallback? onPressed,
  }) {
    return Container(
      margin: const EdgeInsets.all(8),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onPressed,
        child: Text(text!, style: TextStyle(fontSize: 20, color: textColor)),
      ),
    );
  }
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = '';
  String _result = '0';
  String _currentInput = '';
  String _operation = '';
  double _firstNumber = 0;

  void _onButtonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'AC') {
        _expression = '';
        _result = '0';
        _currentInput = '';
        _firstNumber = 0;
        _operation = '';
      } else if (buttonText == '=') {
        _calculateResult();
      } else if (['+', '-', '*', '/', '%'].contains(buttonText)) {
        if (_currentInput.isNotEmpty) {
          _firstNumber = double.parse(_currentInput);
          _operation = buttonText;
          _expression = '$_firstNumber $_operation';
          _currentInput = '';
          // Keep showing the first number as result
          _result = _firstNumber.toStringAsFixed(2);
        }
      } else {
        if (_currentInput.length < 10) {
          if (buttonText == '.' && _currentInput.contains('.')) {
            return;
          }
          _currentInput += buttonText;

          if (_operation.isNotEmpty) {
            _expression = '$_firstNumber $_operation $_currentInput';
            _calculateAndShowResult(); // Calculate as you type
          } else {
            _expression = _currentInput;
            _result = _currentInput;
          }
        }
      }
    });
  }

  void _calculateAndShowResult() {
    if (_currentInput.isNotEmpty && _operation.isNotEmpty) {
      double secondNumber = double.parse(_currentInput);
      double result = 0;

      switch (_operation) {
        case '+':
          result = _firstNumber + secondNumber;
          break;
        case '-':
          result = _firstNumber - secondNumber;
          break;
        case '*':
          result = _firstNumber * secondNumber;
          break;
        case '/':
          result = _firstNumber / secondNumber;
          break;
        case '%':
          result = _firstNumber % secondNumber;
          break;
      }

      _result = result.toStringAsFixed(2);
    }
  }

  void _calculateResult() {
    if (_currentInput.isNotEmpty && _operation.isNotEmpty) {
      double secondNumber = double.parse(_currentInput);
      double result = 0;

      switch (_operation) {
        case '+':
          result = _firstNumber + secondNumber;
          break;
        case '-':
          result = _firstNumber - secondNumber;
          break;
        case '*':
          result = _firstNumber * secondNumber;
          break;
        case '/':
          result = _firstNumber / secondNumber;
          break;
      }

      // _expression = '$_firstNumber $_operation $secondNumber';
      _expression = 'Ans';
      _result = result.toStringAsFixed(2);

      _currentInput = result.toString();
      _operation = '';
      _firstNumber = result;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _expression,
                    style: TextStyle(fontSize: 24, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _result,
                    style: const TextStyle(
                      fontSize: 48,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: GridView.count(
              crossAxisCount: 4,
              children: [
                CalculatorScreen._buildButton(
                  text: 'AC',
                  color: Colors.redAccent,
                  textColor: Colors.white,
                  onPressed: () => _onButtonPressed('AC'),
                ),
                CalculatorScreen._buildButton(
                  text: '()',
                  color: Colors.grey,
                  onPressed: () => _onButtonPressed('()'),
                ),
                CalculatorScreen._buildButton(
                  text: '%',
                  color: Colors.grey,
                  onPressed: () => _onButtonPressed('%'),
                ),
                CalculatorScreen._buildButton(
                  text: '/',
                  color: Colors.orange,
                  textColor: Colors.white,
                  onPressed: () => _onButtonPressed('/'),
                ),

                CalculatorScreen._buildButton(
                  text: '7',
                  onPressed: () => _onButtonPressed('7'),
                ),
                CalculatorScreen._buildButton(
                  text: '8',
                  onPressed: () => _onButtonPressed('8'),
                ),
                CalculatorScreen._buildButton(
                  text: '9',
                  onPressed: () => _onButtonPressed('9'),
                ),
                CalculatorScreen._buildButton(
                  text: 'X',
                  color: Colors.orange,
                  textColor: Colors.white,
                  onPressed: () => _onButtonPressed('*'),
                ),

                CalculatorScreen._buildButton(
                  text: "4",
                  onPressed: () => _onButtonPressed('4'),
                ),
                CalculatorScreen._buildButton(
                  text: '5',
                  onPressed: () => _onButtonPressed('5'),
                ),
                CalculatorScreen._buildButton(
                  text: '6',
                  onPressed: () => _onButtonPressed('6'),
                ),
                CalculatorScreen._buildButton(
                  text: '-',
                  color: Colors.orange,
                  textColor: Colors.white,
                  onPressed: () => _onButtonPressed('-'),
                ),

                CalculatorScreen._buildButton(
                  text: '1',
                  onPressed: () => _onButtonPressed('1'),
                ),
                CalculatorScreen._buildButton(
                  text: '2',
                  onPressed: () => _onButtonPressed('2'),
                ),
                CalculatorScreen._buildButton(
                  text: '3',
                  onPressed: () => _onButtonPressed('3'),
                ),
                CalculatorScreen._buildButton(
                  text: '+',
                  color: Colors.orange,
                  textColor: Colors.white,
                  onPressed: () => _onButtonPressed('+'),
                ),

                GridTile(child: Container()),
                CalculatorScreen._buildButton(
                  text: '0',
                  onPressed: () => _onButtonPressed('0'),
                ),
                CalculatorScreen._buildButton(
                  text: '.',
                  onPressed: () => _onButtonPressed('.'),
                ),
                CalculatorScreen._buildButton(
                  text: '=',
                  color: Colors.green,
                  textColor: Colors.white,
                  onPressed: () => _onButtonPressed('='),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
