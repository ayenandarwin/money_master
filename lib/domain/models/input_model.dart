// input_model.dart
import 'package:flutter/foundation.dart';

class InputModel with ChangeNotifier {
  String _inputText = '';

  String get inputText => _inputText;

  void appendText(String text) {
    _inputText += text;
    notifyListeners();
  }

  void deleteLastCharacter() {
    if (_inputText.isNotEmpty) {
      _inputText = _inputText.substring(0, _inputText.length - 1);
      notifyListeners();
    }
  }

  void setTodayDate() {
    final today = DateTime.now();
    _inputText = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    notifyListeners();
  }

  void clearInput() {
    _inputText = '';
    notifyListeners();
  }

  void submitInput() {
    // You can add any submission logic here
    print('Submitted: $_inputText');
    // For example: clear after submission
    // clearInput();
  }
}