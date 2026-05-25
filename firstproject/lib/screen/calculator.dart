import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {

// Functions //

final TextEditingController num1 = TextEditingController();
final TextEditingController num2 = TextEditingController();
int total = 0;

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    total = 15;
  }


// setstate//

void handleIncrement(){
  setState(() {
  total ++;
  });
}

// addition//

void handleAddition(){
  setState(() {
    total = int.parse(num1.text) + int.parse(num2.text);
  });
}


void handleSubtraction(){
  setState(() {
    total = int.parse(num1.text) + int.parse(num2.text);
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [

            TextFormField(
              controller: num1,
            ),
            TextFormField(
              controller: num2,
            ),
            ElevatedButton(
              onPressed: () {
                handleIncrement();
              },
              child: Text('Increment'),
            ),
            ElevatedButton(
              onPressed: () {
                handleAddition();
              },
              child: Text('addtwonumber'),
            ),
              ElevatedButton(
                onPressed: () {
                  handleSubtraction();
                },
                child: Text('subtracttwonumber'),
              ),
            Text('Total: $total'),
          ],
        ),
      
      ),
    );
  }
}