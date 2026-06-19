import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String textButton;
  final VoidCallback? onPressedButton;
  final double heightButton;
  final double widthButton;

  const CustomButton({super.key,
  required this.textButton,
  required this.onPressedButton,
  this.heightButton = 50,
  this.widthButton = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widthButton,
      height: heightButton,
      child: ElevatedButton(
      onPressed: onPressedButton,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.brown,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      child: Text(textButton)),
    );
  }
}