import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/history_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/calculator_display.dart';
import '../widgets/calculator_button.dart';
import '../widgets/history_panel.dart';
import '../widgets/theme_switcher.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // STATE LOKAL dengan setState
  String _display = '0';
  String _currentExpression = '';
  String? _pendingOperation;
  double? _storedNumber;
  bool _shouldResetDisplay = false;

  // Handle tombol angka
  void _handleNumber(String number) {
    setState(() {
      if (_display == '0' || _shouldResetDisplay) {
        _display = number;
        _shouldResetDisplay = false;
      } else {
        _display += number;
      }
      
      _updateCurrentExpression();
    });
  }

  // Handle operator
  void _handleOperator(String operator) {
    setState(() {
      if (_pendingOperation == null) {
        _storedNumber = double.parse(_display);
        _pendingOperation = operator;
        _shouldResetDisplay = true;
        _currentExpression = '${_formatNumber(_storedNumber!)} $operator ';
      } else {
        // Jika sudah ada operasi pending, hitung dulu
        _calculateIntermediate();
        _pendingOperation = operator;
        _currentExpression = '${_formatNumber(_storedNumber!)} $operator ';
      }
    });
  }

  // Handle equals
  void _handleEquals() {
    if (_pendingOperation == null || _storedNumber == null) return;
    
    setState(() {
      _calculateIntermediate();
      _pendingOperation = null;
      
      // Simpan ke history menggunakan Provider
      final historyProvider = Provider.of<HistoryProvider>(context, listen: false);
      historyProvider.addHistory(
        _currentExpression.trim(),
        _formatNumber(_storedNumber!),
      );
      
      _currentExpression = '';
    });
  }

  // Hitung hasil sementara
  void _calculateIntermediate() {
    final currentNumber = double.parse(_display);
    
    switch (_pendingOperation) {
      case '+':
        _storedNumber = _storedNumber! + currentNumber;
        break;
      case '-':
        _storedNumber = _storedNumber! - currentNumber;
        break;
      case '×':
        _storedNumber = _storedNumber! * currentNumber;
        break;
      case '÷':
        _storedNumber = _storedNumber! / currentNumber;
        break;
    }
    
    _display = _formatNumber(_storedNumber!);
    _shouldResetDisplay = true;
    _currentExpression = '${_formatNumber(_storedNumber!)}';
  }

  // Format angka untuk display
  String _formatNumber(double number) {
    if (number % 1 == 0) {
      return number.toInt().toString();
    } else {
      return number.toStringAsFixed(2).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    }
  }

  // Update ekspresi saat ini
  void _updateCurrentExpression() {
    if (_pendingOperation != null) {
      _currentExpression = '${_formatNumber(_storedNumber!)} $_pendingOperation $_display';
    }
  }

  // Clear semua
  void _clearAll() {
    setState(() {
      _display = '0';
      _currentExpression = '';
      _pendingOperation = null;
      _storedNumber = null;
      _shouldResetDisplay = false;
    });
  }

  // Clear entry
  void _clearEntry() {
    setState(() {
      _display = '0';
      if (_pendingOperation != null) {
        _updateCurrentExpression();
      }
    });
  }

  // Backspace
  void _backspace() {
    setState(() {
      if (_display.length > 1) {
        _display = _display.substring(0, _display.length - 1);
      } else {
        _display = '0';
      }
      _updateCurrentExpression();
    });
  }

  // Decimal point
  void _addDecimal() {
    setState(() {
      if (!_display.contains('.')) {
        _display += '.';
        _updateCurrentExpression();
      }
    });
  }

  // Percentage
  void _percentage() {
    setState(() {
      final value = double.parse(_display) / 100;
      _display = _formatNumber(value);
      _updateCurrentExpression();
    });
  }

  // Toggle sign
  void _toggleSign() {
    setState(() {
      final value = double.parse(_display) * -1;
      _display = _formatNumber(value);
      _updateCurrentExpression();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator SetState + Provider'),
        actions: const [
          ThemeSwitcher(), // Widget untuk toggle theme
        ],
      ),
      body: Column(
        children: [
          // Bagian atas: Display kalkulator dengan setState
          CalculatorDisplay(
            display: _display,
            expression: _currentExpression,
          ),
          
          // Bagian tengah: Tombol kalkulator
          Expanded(
            child: _buildButtonGrid(),
          ),
          
          // Bagian bawah: History dengan Provider
          const HistoryPanel(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _clearAll,
        child: const Icon(Icons.clear_all),
      ),
    );
  }

  Widget _buildButtonGrid() {
    return GridView.count(
      crossAxisCount: 4,
      childAspectRatio: 1.2,
      padding: const EdgeInsets.all(8),
      children: [
        // Baris 1
        CalculatorButton(
          text: 'C',
          color: Colors.redAccent,
          onPressed: _clearEntry,
        ),
        CalculatorButton(
          text: 'CE',
          color: Colors.redAccent,
          onPressed: _clearAll,
        ),
        CalculatorButton(
          text: '⌫',
          color: Colors.orangeAccent,
          onPressed: _backspace,
        ),
        CalculatorButton(
          text: '÷',
          color: Colors.orange,
          onPressed: () => _handleOperator('÷'),
        ),
        
        // Baris 2
        CalculatorButton(
          text: '7',
          onPressed: () => _handleNumber('7'),
        ),
        CalculatorButton(
          text: '8',
          onPressed: () => _handleNumber('8'),
        ),
        CalculatorButton(
          text: '9',
          onPressed: () => _handleNumber('9'),
        ),
        CalculatorButton(
          text: '×',
          color: Colors.orange,
          onPressed: () => _handleOperator('×'),
        ),
        
        // Baris 3
        CalculatorButton(
          text: '4',
          onPressed: () => _handleNumber('4'),
        ),
        CalculatorButton(
          text: '5',
          onPressed: () => _handleNumber('5'),
        ),
        CalculatorButton(
          text: '6',
          onPressed: () => _handleNumber('6'),
        ),
        CalculatorButton(
          text: '-',
          color: Colors.orange,
          onPressed: () => _handleOperator('-'),
        ),
        
        // Baris 4
        CalculatorButton(
          text: '1',
          onPressed: () => _handleNumber('1'),
        ),
        CalculatorButton(
          text: '2',
          onPressed: () => _handleNumber('2'),
        ),
        CalculatorButton(
          text: '3',
          onPressed: () => _handleNumber('3'),
        ),
        CalculatorButton(
          text: '+',
          color: Colors.orange,
          onPressed: () => _handleOperator('+'),
        ),
        
        // Baris 5
        CalculatorButton(
          text: '+/-',
          onPressed: _toggleSign,
        ),
        CalculatorButton(
          text: '0',
          onPressed: () => _handleNumber('0'),
        ),
        CalculatorButton(
          text: '.',
          onPressed: _addDecimal,
        ),
        CalculatorButton(
          text: '=',
          color: Colors.green,
          onPressed: _handleEquals,
        ),
      ],
    );
  }
}