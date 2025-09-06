import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key, this.keypadSubmit});

  final Function(Map<String, dynamic>)? keypadSubmit;

  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _input = '';
  String _today = '';
  final List<List<String>> _keypad = [
    ['7', '8', '9', 'Today', '+'],
    ['4', '5', '6', '-', '⌫'],
    ['1', '2', '3', '.', '✓'],
    ['0', '', '', '', ''],
  ];

  String _formatAmountDisplay(String amount) {
    if (amount.isEmpty) return '0';
    if (amount.endsWith('+') || amount.endsWith('-') || amount.endsWith('.')) {
      return amount; // Don't format if it ends with an operator or decimal
    }
    try {
      // Simple evaluation for display if it's a simple expression
      if (amount.contains('+')) {
        final parts = amount.split('+');
        return NumberFormat.currency(
          symbol: '',
          decimalDigits: 0,
        ).format(double.parse(parts[0]) + double.parse(parts[1]));
      } else if (amount.contains('-')) {
        final parts = amount.split('-');
        return NumberFormat.currency(
          symbol: '',
          decimalDigits: 0,
        ).format(double.parse(parts[0]) - double.parse(parts[1]));
      }
      return NumberFormat.currency(symbol: '', decimalDigits: 0).format(double.parse(amount));
    } catch (e) {
      return amount; // Return as is if parsing fails
    }
  }

  void _onKeyPressed(String key) {
    setState(() {
      if (key == '⌫') {
        if (_input.isNotEmpty) {
          _input = _input.substring(0, _input.length - 1);
        }
      } else if (key == 'Today') {
        final now = DateTime.now();
        _today =
            '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
        /* _input +=
            '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';*/
      } else if (key == '✓') {
        _submitInput();
      } else if (key.isNotEmpty) {
        _input += key;
      }
    });
  }

  void _submitInput() {
    Map<String, dynamic> submitData = {"amount": _input, "date": _today};
    widget.keypadSubmit?.call(submitData);
  }

  void _clearInput() {
    setState(() {
      _input = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /*Text(_input),
        Container(
          padding: EdgeInsets.all(16),
          child: TextField(
            controller: TextEditingController(text: _input),
            readOnly: true,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Input',
              suffixIcon: _input.isNotEmpty
                  ? IconButton(icon: Icon(Icons.clear), onPressed: _clearInput)
                  : null,
            ),
            style: TextStyle(fontSize: 20),
          ),
        ),*/
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  // Format the displayed amount. Handle simple expressions.
                  _formatAmountDisplay(_input),

                  //_input,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: TextEditingController(text: _today),
                decoration: InputDecoration(
                  //labelText: 'Note: ${DateFormat('MMM dd').format(transactionDate)}',
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.camera_alt, color: Colors.grey),
                    onPressed: () {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(const SnackBar(content: Text('Camera functionality')));
                    },
                  ),
                  filled: true,
                  fillColor: Theme.of(context).cardTheme.color,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: const TextStyle(color: Colors.black),
              ),
            ],
          ),
        ),

        // Keypad
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: GridView.builder(
              physics: NeverScrollableScrollPhysics(), // Disable scrolling
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.2,
              ),
              itemCount: _keypad.length * 5,
              itemBuilder: (context, index) {
                final row = index ~/ 5;
                final col = index % 5;
                final key = _keypad[row][col];

                if (key.isEmpty) {
                  return SizedBox.shrink(); // Empty space
                }

                return _KeypadButton(label: key, onPressed: () => _onKeyPressed(key));
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _KeypadButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _KeypadButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: _getButtonColor(label),
        foregroundColor: _getTextColor(label),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: EdgeInsets.all(8),
      ),
      child: Text(label, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Color _getButtonColor(String label) {
    switch (label) {
      case 'Today':
      case '✓':
        return Colors.blue;
      case '⌫':
        return Colors.red;
      case '+':
      case '-':
        return Colors.orange;
      default:
        return Colors.grey[200]!;
    }
  }

  Color _getTextColor(String label) {
    switch (label) {
      case 'Today':
      case '✓':
      case '⌫':
        return Colors.white;
      default:
        return Colors.black;
    }
  }
}
