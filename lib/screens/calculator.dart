import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _Calculator();
}

class _Calculator extends State<Calculator> {
  TextEditingController inputController = TextEditingController();

  String fromValue = "Decimal";
  String toValue = "Binary";
  String result = "";

  List<String> systems = ["Binary", "Decimal", "Octal", "Hex"];

void convert() {
  setState(() {
    String input = inputController.text.trim();

    try {
      int decimalValue;

      // STEP 1: Convert FROM system → Decimal
      if (fromValue == "Binary") {
        decimalValue = int.parse(input, radix: 2);
      } 
      else if (fromValue == "Decimal") {
        decimalValue = int.parse(input);
      } 
      else if (fromValue == "Octal") {
        // 🔥 FIX: validate octal input first
        if (!RegExp(r'^[0-7]+$').hasMatch(input)) {
          result = "Invalid Octal Number";
          return;
        }
        decimalValue = int.parse(input, radix: 8);
      } 
      else if (fromValue == "Hex") {
        decimalValue = int.parse(input, radix: 16);
      } 
      else {
        result = "Invalid From System";
        return;
      }

      // STEP 2: Convert Decimal → Target system
      if (toValue == "Binary") {
        result = decimalValue.toRadixString(2);
      } 
      else if (toValue == "Decimal") {
        result = decimalValue.toString();
      } 
      else if (toValue == "Octal") {
        result = decimalValue.toRadixString(8);
      } 
      else if (toValue == "Hex") {
        result = decimalValue.toRadixString(16).toUpperCase();
      } 
      else {
        result = "Invalid To System";
      }

    } catch (e) {
      result = "Invalid Input";
    }
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 100,
        leadingWidth: 90,
        backgroundColor: Colors.lightBlue,
        leading: Image.asset("assets/images/cal2.png"),
        title: const Text(
          "NUM SYS CAL",
          style: TextStyle(
            fontFamily: "Toon",
            color: Colors.white,
            fontSize: 40,
            shadows: [
              Shadow(
                offset: Offset(2, 2),
                blurRadius: 4,
                color: Colors.black54,
              ),
            ],
          ),
        ),
      ),

      body: Center(
        child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // 🔢 INPUT FIELD
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.6,
              child: TextField(
                controller: inputController,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔽 FROM DROPDOWN
            DropdownButton<String>(
              value: fromValue,
              items: systems.map((value) {
                return DropdownMenuItem(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  fromValue = value!;
                });
              },
            ),

            const SizedBox(height: 10),

            // 🔽 TO DROPDOWN
            DropdownButton<String>(
              value: toValue,
              items: systems.map((value) {
                return DropdownMenuItem(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  toValue = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            // 🔘 BUTTON
            TextButton(
              onPressed: convert,
              style: TextButton.styleFrom(
                backgroundColor: Colors.lightBlue,
                padding: const EdgeInsets.symmetric(
                    horizontal: 30, vertical: 10),
              ),
              child: const Text(
                "Convert",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Toon",
                  fontSize: 25,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 📊 RESULT
            Text(
              result,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    ),);
  }
}