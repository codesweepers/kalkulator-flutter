import 'package:flutter/foundation.dart';

class HistoryProvider extends ChangeNotifier {
  List<String> _history = [];
  
  List<String> get history => _history;
  
  void addHistory(String expression, String result) {
    final entry = '$expression = $result';
    _history.insert(0, entry);
    
    // Keep only last 10 entries
    if (_history.length > 10) {
      _history.removeLast();
    }
    
    notifyListeners();
  }
  
  void clearHistory() {
    _history.clear();
    notifyListeners();
  }
  
  double calculateExpression(String expression) {
    try {
      // Simple expression evaluation
      expression = expression.replaceAll('×', '*').replaceAll('÷', '/');
      return _evaluate(expression);
    } catch (e) {
      return 0;
    }
  }
  
  double _evaluate(String expression) {
    // Simple parser for basic operations
    List<String> parts = expression.split(RegExp(r'[\+\-\*/]'));
    List<String> operators = expression.split(RegExp(r'[0-9\.]')).where((e) => e.isNotEmpty).toList();
    
    double result = double.parse(parts[0]);
    
    for (int i = 0; i < operators.length; i++) {
      double nextNumber = double.parse(parts[i + 1]);
      
      switch (operators[i]) {
        case '+':
          result += nextNumber;
          break;
        case '-':
          result -= nextNumber;
          break;
        case '*':
          result *= nextNumber;
          break;
        case '/':
          result /= nextNumber;
          break;
      }
    }
    
    return result;
  }
}