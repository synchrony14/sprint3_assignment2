import 'package:flutter/material.dart';

class VaToggleSwitch extends StatelessWidget {
  const VaToggleSwitch({
    Key? key,
    required this.usingVASurvivingSpouseBenefits,
    required this.onChanged,
  }) : super(key: key);

  final bool usingVASurvivingSpouseBenefits;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Is the borrower using VA",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  "surviving spouse benefits?",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const Spacer(),
            Switch(
              value: usingVASurvivingSpouseBenefits,
              onChanged: onChanged,
              activeColor: Colors.green,  
              inactiveTrackColor: Colors.grey, 
              inactiveThumbColor: Colors.white, 
            ),
          ],
        ),
      ),
    );
  }
}
