import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Input & Dropdown',
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Variabel untuk TextField
  String _inputText = "";

  // Variabel untuk Dropdown
  String _selectedOption = 'Pilihan 1';
  final List<String> _options = ['Pilihan 1', 'Pilihan 2', 'Pilihan 3'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Input & Dropdown")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // TextField untuk input real-time
            TextField(
              decoration: InputDecoration(
                labelText: 'Ketik sesuatu...',
                border: OutlineInputBorder(),
              ),
              onChanged: (text) {
                setState(() {
                  _inputText = text;
                });
              },
            ),
            SizedBox(height: 20),
            Text("Hasil Input: $_inputText", style: TextStyle(fontSize: 18)),
            SizedBox(height: 40),

            // Dropdown untuk memilih opsi
            DropdownButton<String>(
              value: _selectedOption,
              items: _options.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedOption = newValue!;
                });
              },
            ),
            SizedBox(height: 20),
            Text(
              "Opsi yang dipilih: $_selectedOption",
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
