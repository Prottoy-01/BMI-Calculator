import 'package:flutter/material.dart';

class Calculate extends StatefulWidget {
  final double height;
  final double weight;
  double result() {
    double bmi = weight / (height * height);
    return bmi;
  }

  String bmistatus() {
    double bmi = result();
    if (bmi < 16.0) {
      return ("Severely Underweight");
    } else if (bmi >= 16.0 && bmi <= 18.4) {
      return ("Underweight");
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      return ("Normal");
    } else if (bmi >= 25.0 && bmi <= 29.9) {
      return ("Overweight");
    } else if (bmi >= 30.0 && bmi <= 34.9) {
      return ("Obesity Class 1 (Moderate)");
    } else if (bmi >= 35.0 && bmi <= 39.9) {
      return ("Obesity Class 2 (Severe)");
    } else {
      return ("Obesity");
    }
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
              SizedBox(height: 20),
              Text('Your BMI Status is:', style: TextStyle(fontSize: 24)),
              SizedBox(height: 20),
              Text(
                widget.bmistatus().toString(),
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
