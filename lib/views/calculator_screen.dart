import 'package:flutter/material.dart';
import 'dart:math';
import 'package:todo_craft/widgets/calculator_button.dart';
import 'package:todo_craft/widgets/calculator_display.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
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
      } else if (buttonText == 'C') {
        if (_currentInput.isNotEmpty) {
          _currentInput = _currentInput.substring(0, _currentInput.length - 1);
          if (_currentInput.isEmpty) {
            _currentInput = '';
            _result = _operation.isEmpty ? '0' : _firstNumber.toString();
          } else {
            _result = _currentInput;
          }
          
          if (_operation.isNotEmpty) {
            _expression = '$_firstNumber $_operation $_currentInput';
          } else {
            _expression = _currentInput;
          }
        }
      } else if (buttonText == '=') {
        _calculateResult();
      } else if (['+', '-', '×', '÷', '%', '^'].contains(buttonText)) {
        if (_currentInput.isNotEmpty) {
          _firstNumber = double.parse(_currentInput);
          _operation = buttonText;
          _expression = '$_firstNumber $_operation';
          _currentInput = '';
          // Keep showing the first number as result
          _result = _formatNumber(_firstNumber);
        } else if (_result != '0' && _operation.isEmpty) {
          // If there's a result but no current operation, use the result as first number
          _firstNumber = double.parse(_result);
          _operation = buttonText;
          _expression = '$_firstNumber $_operation';
        }
      } else if (buttonText == '±') {
        if (_currentInput.isNotEmpty) {
          if (_currentInput.startsWith('-')) {
            _currentInput = _currentInput.substring(1);
          } else {
            _currentInput = '-$_currentInput';
          }
          
          if (_operation.isNotEmpty) {
            _expression = '$_firstNumber $_operation $_currentInput';
          } else {
            _expression = _currentInput;
          }
          _result = _currentInput;
        } else if (_result != '0') {
          double temp = double.parse(_result) * -1;
          _result = _formatNumber(temp);
          if (_operation.isEmpty) {
            _expression = _result;
          }
        }
      } else if (buttonText == '√') {
        if (_currentInput.isNotEmpty) {
          double value = double.parse(_currentInput);
          if (value >= 0) {
            double squareRoot = sqrt(value);
            _currentInput = _formatNumber(squareRoot);
            _result = _currentInput;
            _expression = '√($_currentInput)';
          }
        } else if (_result != '0') {
          double value = double.parse(_result);
          if (value >= 0) {
            double squareRoot = sqrt(value);
            _result = _formatNumber(squareRoot);
            _expression = '√($value)';
          }
        }
      } else {
        if (_currentInput.length < 12) {
          if (buttonText == '.' && _currentInput.contains('.')) {
            return;
          }
          
          // If it's the first decimal point and there's no number yet, add 0 before
          if (buttonText == '.' && _currentInput.isEmpty) {
            _currentInput = '0.';
          } else {
            _currentInput += buttonText;
          }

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

  String _formatNumber(double number) {
    // Remove trailing zeros for whole numbers
    if (number == number.toInt()) {
      return number.toInt().toString();
    }
    
    // Format with proper decimal places
    String numStr = number.toString();
    if (numStr.contains('.') && numStr.split('.')[1].length > 8) {
      return number.toStringAsFixed(8);
    }
    
    return numStr;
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
        case '×':
          result = _firstNumber * secondNumber;
          break;
        case '÷':
          if (secondNumber != 0) {
            result = _firstNumber / secondNumber;
          } else {
            _result = 'Error';
            return;
          }
          break;
        case '%':
          result = _firstNumber % secondNumber;
          break;
        case '^':
          result = pow(_firstNumber, secondNumber).toDouble();
          break;
      }

      _result = _formatNumber(result);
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
        case '×':
          result = _firstNumber * secondNumber;
          break;
        case '÷':
          if (secondNumber != 0) {
            result = _firstNumber / secondNumber;
          } else {
            _result = 'Error';
            return;
          }
          break;
        case '%':
          result = _firstNumber % secondNumber;
          break;
        case '^':
          result = pow(_firstNumber, secondNumber).toDouble();
          break;
      }

      // No need to add to history anymore
      
      _expression = 'Ans'; // Show "Ans" instead of clearing expression
      _result = _formatNumber(result);

      _currentInput = _result;
      _operation = '';
      _firstNumber = result;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Define colors inspired by Google Calculator
    final operatorColor = const Color(0xFF4285F4); // Google Blue
    final clearColor = const Color(0xFFDB4437); // Google Red
    final equalColor = const Color(0xFF4285F4); // Google Blue
    final buttonColor = const Color(0xFFF1F3F4); // Light gray
    final numberColor = const Color(0xFF202124); // Almost black
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Calculator',
          style: TextStyle(
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Display area
            Expanded(
              flex: 2,
              child: CalculatorDisplay(
                expression: _expression,
                result: _result,
              ),
            ),
            
            // Divider
            const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
            
            // Buttons area
            Expanded(
              flex: 5,
              child: Container(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    // Row 1
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: CalculatorButton(
                              text: 'AC',
                              color: buttonColor,
                              textColor: clearColor,
                              isClear: true,
                              onPressed: () => _onButtonPressed('AC'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              icon: Icons.backspace_outlined,
                              color: buttonColor,
                              textColor: operatorColor,
                              onPressed: () => _onButtonPressed('C'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '±',
                              color: buttonColor,
                              textColor: operatorColor,
                              onPressed: () => _onButtonPressed('±'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '÷',
                              color: buttonColor,
                              textColor: operatorColor,
                              isOperator: true,
                              onPressed: () => _onButtonPressed('÷'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Row 2
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: CalculatorButton(
                              text: '7',
                              color: buttonColor,
                              textColor: numberColor,
                              onPressed: () => _onButtonPressed('7'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '8',
                              color: buttonColor,
                              textColor: numberColor,
                              onPressed: () => _onButtonPressed('8'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '9',
                              color: buttonColor,
                              textColor: numberColor,
                              onPressed: () => _onButtonPressed('9'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '×',
                              color: buttonColor,
                              textColor: operatorColor,
                              isOperator: true,
                              onPressed: () => _onButtonPressed('×'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Row 3
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: CalculatorButton(
                              text: '4',
                              color: buttonColor,
                              textColor: numberColor,
                              onPressed: () => _onButtonPressed('4'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '5',
                              color: buttonColor,
                              textColor: numberColor,
                              onPressed: () => _onButtonPressed('5'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '6',
                              color: buttonColor,
                              textColor: numberColor,
                              onPressed: () => _onButtonPressed('6'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '-',
                              color: buttonColor,
                              textColor: operatorColor,
                              isOperator: true,
                              onPressed: () => _onButtonPressed('-'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Row 4
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: CalculatorButton(
                              text: '1',
                              color: buttonColor,
                              textColor: numberColor,
                              onPressed: () => _onButtonPressed('1'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '2',
                              color: buttonColor,
                              textColor: numberColor,
                              onPressed: () => _onButtonPressed('2'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '3',
                              color: buttonColor,
                              textColor: numberColor,
                              onPressed: () => _onButtonPressed('3'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '+',
                              color: buttonColor,
                              textColor: operatorColor,
                              isOperator: true,
                              onPressed: () => _onButtonPressed('+'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Row 5
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: CalculatorButton(
                              text: '%',
                              color: buttonColor,
                              textColor: operatorColor,
                              onPressed: () => _onButtonPressed('%'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '0',
                              color: buttonColor,
                              textColor: numberColor,
                              onPressed: () => _onButtonPressed('0'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '.',
                              color: buttonColor,
                              textColor: numberColor,
                              onPressed: () => _onButtonPressed('.'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '=',
                              color: equalColor,
                              textColor: Colors.white,
                              isEqual: true,
                              onPressed: () => _onButtonPressed('='),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Row 6 (Scientific features)
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: CalculatorButton(
                              text: '^',
                              color: buttonColor,
                              textColor: operatorColor,
                              onPressed: () => _onButtonPressed('^'),
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              text: '√',
                              color: buttonColor,
                              textColor: operatorColor,
                              onPressed: () => _onButtonPressed('√'),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Container(
                              margin: const EdgeInsets.all(8),
                              child: Material(
                                color: buttonColor,
                                borderRadius: BorderRadius.circular(50),
                                child: InkWell(
                                  onTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('More scientific features coming soon!'),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  },
                                  borderRadius: BorderRadius.circular(50),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'More',
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: operatorColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
