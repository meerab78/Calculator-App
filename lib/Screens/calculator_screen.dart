import 'package:calculator_app/constants/app_colors.dart';
import 'package:calculator_app/logic/calculator_engine.dart';
import 'package:calculator_app/widgets/button_grid.dart';
import 'package:calculator_app/widgets/calc_display.dart';
import 'package:flutter/material.dart';



class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorEngine _engine = CalculatorEngine();

  String _display = '0';   
  String _preview = '';    

  String _currentInput = ''; 
  bool _justPressedEquals = false; 

  void _updatePreview() {
    if (_engine.total == null) {
      _preview = '';
      return;
    }

    if (_currentInput.isEmpty) {
     
      _preview = _engine.formatResult(_engine.total!);
      return;
    }

    final typedNumber = double.tryParse(_currentInput);
    if (typedNumber == null) {
      _preview = '';
      return;
    }

    final peeked = _engine.previewResult(typedNumber);
    _preview = peeked == null ? '' : _engine.formatResult(peeked);
  }

  void _onKeyPress(String key) {
    setState(() {
      if (key == 'AC') {
        _handleClear();
      } else if (key == '⌫') {
        _handleBackspace();
      } else if (key == '+' || key == '-' || key == '×' || key == '÷') {
        _handleOperator(key);
      } else if (key == '=') {
        _handleEquals();
      } else if (key == '.') {
        _handleDecimalPoint();
      } else {
        _handleDigit(key);
      }
    });
  }


  void _handleDigit(String digit) {
    if (_justPressedEquals) {
      
      _display = '';
      _currentInput = '';
      _engine.clear();
      _justPressedEquals = false;
    }

    _currentInput += digit;
    _display = _display == '0' ? digit : _display + digit;
    _updatePreview();
  }

  void _handleDecimalPoint() {
    if (!_currentInput.contains('.')) {
      final toAdd = _currentInput.isEmpty ? '0.' : '.';
      _currentInput += toAdd;
      _display += toAdd;
      _updatePreview();
    }
  }

 
  void _handleBackspace() {
    if (_display.isEmpty || _display == '0') return;

    final lastChar = _display[_display.length - 1];

   
    if (_currentInput.isNotEmpty) {
      _currentInput = _currentInput.substring(0, _currentInput.length - 1);
      _display = _display.substring(0, _display.length - 1);
    } else if ('+-×÷'.contains(lastChar)) {
   
      _display = _display.substring(0, _display.length - 1);
      _engine.pendingOperator = null;
    }

    if (_display.isEmpty) _display = '0';
    _updatePreview();
  }

  
  void _handleOperator(String key) {
    _justPressedEquals = false;

    if (_currentInput.isEmpty && _engine.total == null) {
      return; 
    }

    if (_currentInput.isNotEmpty) {
      final number = double.parse(_currentInput);
      final error = _engine.pendingOperator == null
          ? _startTotal(number)
          : _engine.applyPendingOperation(number);

      if (error != null) {
        _display = error;
        _resetAfterError();
        return;
      }
    }

    _engine.pendingOperator = _symbolToOperator(key);
    _display += key; 
    _currentInput = '';
    _updatePreview();
  }

  String? _startTotal(double number) {
    _engine.total = number;
    return null;
  }

 
  void _handleEquals() {
    if (_currentInput.isEmpty || _engine.pendingOperator == null) return;

    final number = double.parse(_currentInput);
    final error = _engine.applyPendingOperation(number);

    if (error != null) {
      _display = error;
      _resetAfterError();
      return;
    }

    _display = _engine.formatResult(_engine.total!);
    _currentInput = '';
    _engine.pendingOperator = null;
    _justPressedEquals = true;
    _preview = ''; 
  }

  void _handleClear() {
    _engine.clear();
    _currentInput = '';
    _display = '0';
    _preview = '';
    _justPressedEquals = false;
  }

  void _resetAfterError() {
    _engine.clear();
    _currentInput = '';
    _preview = '';
    _justPressedEquals = true; 
  }

  String _symbolToOperator(String key) {
    if (key == '×') return '*';
    if (key == '÷') return '/';
    return key;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: const Icon(Icons.history, color: Colors.black87),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.more_vert, color: Colors.black87),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: CalcDisplay(display: _display, preview: _preview),
            ),
            Expanded(
              flex: 5,
              child: ButtonGrid(onKeyPress: _onKeyPress),
            ),
          ],
        ),
      ),
    );
  }
}