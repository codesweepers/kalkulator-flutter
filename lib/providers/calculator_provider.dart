import 'package:flutter/foundation.dart';

class CalculatorProvider extends ChangeNotifier {
  // HISTORY DATA (Disimpan menggunakan Provider)
  List<String> _calculationHistory = [];
  
  List<String> get calculationHistory => _calculationHistory;
  
  void addToHistory(String calculation, String result) {
    _calculationHistory.insert(0, '$calculation = $result');
    
    // Batasi history maksimal 10 item
    if (_calculationHistory.length > 10) {
      _calculationHistory.removeLast();
    }
    
    notifyListeners();
  }
  
  void clearHistory() {
    _calculationHistory.clear();
    notifyListeners();
  }
  
  // THEME MODE (Contoh state lain yang di-manage Provider)
  bool _isDarkMode = false;
  
  bool get isDarkMode => _isDarkMode;
  
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}