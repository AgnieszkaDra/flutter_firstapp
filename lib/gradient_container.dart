import 'package:first_app/dice_roller.dart';
import 'package:flutter/material.dart';

// Alignment? startAlignment;
const startAlignment = Alignment.topLeft;
const endAlignment = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
  const GradientContainer(this.color1, this.color2, {super.key});

  const GradientContainer.purple({super.key})
    : color1 = Colors.deepPurple,
      color2 = Colors.indigoAccent;

  final Color color1;
  final Color color2;
  
  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color1, color2],
          begin: startAlignment, // <- początek gradientu
          end: endAlignment, // <- tutaj lista kolorów
        ),
      ),
      child: Center(
        child: DiceRoller()
      ),
    );
  }
}
