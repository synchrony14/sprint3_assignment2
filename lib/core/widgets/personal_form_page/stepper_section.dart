import 'package:flutter/material.dart';

class StepperSection extends StatelessWidget {
  final int currentStep;
  final Color activeStepColor; // Accept primary color

  const StepperSection({
    Key? key,
    required this.currentStep,
    required this.activeStepColor, // Add this parameter
  }) : super(key: key);

  Widget _buildStepCircle(IconData icon, bool active) {
    return CircleAvatar(
      radius: 20,
      backgroundColor: active
          ? activeStepColor // Use passed primary color for active step
          : Colors.grey[300], // Inactive step color
      child: Icon(icon, color: Colors.white),
    );
  }

  Widget _buildStepLine() {
    return Container(width: 24, height: 2, color: Colors.grey[300]);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildStepCircle(Icons.person, currentStep >= 1),
        _buildStepLine(),
        _buildStepCircle(Icons.home, currentStep >= 2),
        _buildStepLine(),
        _buildStepCircle(Icons.attach_money, currentStep >= 3),
        _buildStepLine(),
        _buildStepCircle(Icons.list_alt, currentStep >= 4),
        _buildStepLine(),
        _buildStepCircle(Icons.people, currentStep >= 5),
      ],
    );
  }
}
