import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});

  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  // Variabel State
  String _output = "0";
  String _currentNum = "0";
  double _num1 = 0.0;
  double _num2 = 0.0;
  String _operand = "";

  // Logika Kalkulator
  void buttonPressed(String buttonText) {
    if (buttonText == "C") {
      // Reset semua variabel
      _currentNum = "0";
      _num1 = 0.0;
      _num2 = 0.0;
      _operand = "";
      _output = "0";
    } else if (buttonText == "+" ||
        buttonText == "-" ||
        buttonText == "/" ||
        buttonText == "X") {
      // Simpan angka pertama dan operand
      _num1 = double.parse(_output);
      _operand = buttonText;
      _currentNum = "0"; // Reset currentNum untuk input angka kedua
    } else if (buttonText == ".") {
      // Logika desimal: hanya boleh ada satu titik
      if (_currentNum.contains(".")) {
        return;
      } else {
        _currentNum = _currentNum + buttonText;
      }
    } else if (buttonText == "=") {
      // Eksekusi logika matematika
      _num2 = double.parse(_output);

      if (_operand == "+") {
        _currentNum = (_num1 + _num2).toString();
      }
      if (_operand == "-") {
        _currentNum = (_num1 - _num2).toString();
      }
      if (_operand == "X") {
        _currentNum = (_num1 * _num2).toString();
      }
      if (_operand == "/") {
        _currentNum = _num2 == 0 ? "Error" : (_num1 / _num2).toString();
      }

      // Reset operand setelah hasil keluar
      _num1 = 0.0;
      _num2 = 0.0;
      _operand = "";
    } else {
      // Jika input adalah angka (0-9)
      if (_currentNum == "0") {
        _currentNum = buttonText;
      } else {
        _currentNum = _currentNum + buttonText;
      }
    }

    // Update UI dengan setState
    setState(() {
      // Hapus .0 jika hasil adalah bilangan bulat (contoh: 5.0 menjadi 5)
      if (_currentNum.contains(".") && !_currentNum.contains("Error")) {
          double temp = double.parse(_currentNum);
          if (temp % 1 == 0) {
             _output = temp.toInt().toString();
          } else {
             _output = _currentNum;
          }
      } else {
         _output = _currentNum;
      }
    });
  }

  // Widget Tombol
  Widget buildButton(String buttonText, Color buttonColor, Color textColor) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(10.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            padding: const EdgeInsets.all(20.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
          ),
          child: Text(
            buttonText,
            style: TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          onPressed: () => buttonPressed(buttonText),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculator Simple"),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: <Widget>[
          // Layar Tampilan (Display)
          Container(
            alignment: Alignment.centerRight,
            padding:
                const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12.0),
            child: Text(
              _output,
              style: const TextStyle(
                fontSize: 48.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Expanded(
            child: Divider(),
          ),
          
          // Baris Tombol
          Column(
            children: [
              Row(
                children: [
                  buildButton("7", Colors.grey[200]!, Colors.black),
                  buildButton("8", Colors.grey[200]!, Colors.black),
                  buildButton("9", Colors.grey[200]!, Colors.black),
                  buildButton("/", Colors.orange, Colors.white),
                ],
              ),
              Row(
                children: [
                  buildButton("4", Colors.grey[200]!, Colors.black),
                  buildButton("5", Colors.grey[200]!, Colors.black),
                  buildButton("6", Colors.grey[200]!, Colors.black),
                  buildButton("X", Colors.orange, Colors.white),
                ],
              ),
              Row(
                children: [
                  buildButton("1", Colors.grey[200]!, Colors.black),
                  buildButton("2", Colors.grey[200]!, Colors.black),
                  buildButton("3", Colors.grey[200]!, Colors.black),
                  buildButton("-", Colors.orange, Colors.white),
                ],
              ),
              Row(
                children: [
                  buildButton(".", Colors.grey[200]!, Colors.black),
                  buildButton("0", Colors.grey[200]!, Colors.black),
                  buildButton("C", Colors.redAccent, Colors.white), // Tombol Clear
                  buildButton("+", Colors.orange, Colors.white),
                ],
              ),
              Row(
                children: [
                  buildButton("=", Colors.green, Colors.white),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}