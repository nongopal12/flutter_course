import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorPage(),
    ));

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

enum MsgType { none, error, success }

class _CalculatorPageState extends State<CalculatorPage> {
  final _n1 = TextEditingController();
  final _n2 = TextEditingController();

  String _message = '';
  MsgType _msgType = MsgType.none;

  void _showError(String text) {
    setState(() {
      _message = text;
      _msgType = MsgType.error;
    });
  }

  void _showResult(num value) {
    setState(() {
      _message = 'Result = $value';
      _msgType = MsgType.success;
    });
  }

  void _sum() {
    final a = _n1.text.trim();
    final b = _n2.text.trim();
    if (a.isEmpty || b.isEmpty) return _showError('Please input both numbers');

    final x = num.tryParse(a);
    final y = num.tryParse(b);
    if (x == null || y == null) return _showError('Please input only numbers');

    _showResult(x + y);
  }

  void _power() {
    final a = _n1.text.trim();
    final b = _n2.text.trim();
    if (a.isEmpty || b.isEmpty) return _showError('Please input both numbers');

    final x = num.tryParse(a);
    final y = num.tryParse(b);
    if (x == null || y == null) return _showError('Please input only numbers');

    
    _showResult(num.parse((x.toDouble()).toStringAsFixed(10))
        .toInt()
        .toDouble()
        .powInt(y.toInt()));
  }

  void _clear() {
    _n1.clear();
    _n2.clear();
    setState(() {
      _message = '';
      _msgType = MsgType.none;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[50], // พื้นหลังทั้งหน้าเหมือนตัวอย่าง
      appBar: AppBar(title: const Text('Calculator')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _n1,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Number 1',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _n2,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Number 2',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),

                
                ElevatedButton(
                  onPressed: _sum,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                  ),
                  child: const Text('Sum'),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _power,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                  ),
                  child: const Text('Power'),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _clear,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                  ),
                  child: const Text('Clear'),
                ),
                const SizedBox(height: 12),

                
                if (_msgType != MsgType.none)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: _msgType == MsgType.error
                          ? Colors.red[50]
                          : Colors.green[50],          
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _message,
                      style: TextStyle(
                        color:
                            _msgType == MsgType.error ? Colors.red : Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

extension _PowInt on double {
  num powInt(int n) {
    num base = this;
    num res = 1;
    for (int i = 0; i < n; i++) {
      res *= base;
    }
    return res;
  }
}
