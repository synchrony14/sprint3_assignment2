import 'package:flutter/material.dart';

//Primary Button Section
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.text, required this.onPressed});

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color.fromARGB(255, 13, 28, 167),
          foregroundColor: Colors.white,
        ),
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }
}

//Secondary Button Section
class OutlinedButtonWidget extends StatelessWidget {
  const OutlinedButtonWidget({super.key, required this.text, required this.onPressed});

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.blue,
          side: const BorderSide(
            color: Color.fromARGB(255, 13, 28, 167)
          ),
        ),
        onPressed: onPressed,
        child: Text(text,
          style: TextStyle(
            color: Color.fromARGB(255, 13, 28, 167),
          ),
        ),
      ),
    );
  }
}
