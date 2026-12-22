import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(
    home: Calculator(),
  ));
}

class Calculator extends StatefulWidget {
  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  final TextEditingController num1 = TextEditingController();
  final TextEditingController num2 = TextEditingController();
  String answer = "";

  void calculate(String operation) {
    double a = double.parse(num1.text);
    double b = double.parse(num2.text);

    setState(() {
      if (operation == "+") {
        answer = (a+b).toString();
      }
      else if (operation == "-") {
        answer = (a-b).toString();
      }
      else if (operation == "*") {
        answer = (a*b).toString();
      }
      else if (operation == "/") {
        answer = (a/b).toString();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator"),
      ),

      body: Padding(padding: EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: num1,
                keyboardType: TextInputType.numberWithOptions(),
                decoration: InputDecoration(labelText: "Enter First NUmber"),
              ),

              TextField(
                controller: num2,
                keyboardType: TextInputType.numberWithOptions(),
                decoration: InputDecoration(labelText: "Enter Second Number"),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: () => calculate('+'), child: Text('+')),
                  ElevatedButton(onPressed: () => calculate('-'), child: Text('-')),
                  ElevatedButton(onPressed: () => calculate('*'), child: Text('*')),
                  ElevatedButton(onPressed: () => calculate('/'), child: Text('/')),
                ],
              ),

              TextField(
                controller: TextEditingController(text: answer),
        decoration: InputDecoration(
        labelText: "Answer",
        hintText: answer,

    ),
    )
        ],
      ),),
    );
  }
}
