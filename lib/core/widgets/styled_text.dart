import 'package:flutter/material.dart';

// Primary Text Section
class PrimaryText extends StatelessWidget {
  const PrimaryText({
    super.key,
    required this.text,
    this.align = TextAlign.left,
    this.weight = FontWeight.bold,
    this.size = 18,
    this.color,
  });

  final String text;
  final TextAlign align;
  final FontWeight weight;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: TextStyle(
        fontSize: size,
        fontWeight: weight,
        color: color ?? const Color.fromARGB(255, 13, 28, 167),
      ),
    );
  }
}

// Secondary Text Section
class SecondaryText extends StatelessWidget {
  const SecondaryText({
    super.key,
    required this.text,
    this.align = TextAlign.center,
    this.size = 14,
    this.color,
    this.weight = FontWeight.normal,
  });

  final String text;
  final TextAlign align;
  final double size;
  final Color? color;
  final FontWeight weight;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: TextStyle(
        fontSize: size,
        fontWeight: weight,
        color: color ?? const Color.fromARGB(255, 13, 28, 167),
      ),
    );
  }
}

// Dialog Subtext Section
class DialogSubText extends StatelessWidget {
  const DialogSubText({
    super.key,
    required this.text,
    this.align = TextAlign.center,
    this.size = 14,
    this.color,
    this.weight = FontWeight.normal,
  });

  final String text;
  final TextAlign align;
  final double size;
  final Color? color;
  final FontWeight weight;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: TextStyle(
        fontSize: size,
        fontWeight: weight,
        color: color ?? Colors.black,
      ),
    );
  }
}
