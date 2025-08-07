import 'package:flutter/material.dart';

class Calculate extends StatefulWidget {
  final double height;
  final double weight;
  double result() {
    double bmi = weight / (height * height);
    return bmi;
  }

  const Calculate({super.key, required this.height, required this.weight});

  @override
  State<Calculate> createState() => _CalculateState();
}

class _CalculateState extends State<Calculate> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI Result')),
      body: Center(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Your BMI is:', style: TextStyle(fontSize: 24)),
              SizedBox(height: 20),
              Text(
                widget.result().toStringAsFixed(2),
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
