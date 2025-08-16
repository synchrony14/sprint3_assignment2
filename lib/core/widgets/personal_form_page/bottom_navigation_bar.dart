import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/core/widgets/styled_button.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onNext;
  final VoidCallback? onPrevious; // Add this line to support "Previous" button

  const BottomNavigationBarWidget({
    Key? key,
    required this.onCancel,
    required this.onNext,
    this.onPrevious, // Optional callback for "Previous" button
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            // If `onPrevious` is not null, show the "Previous" button
            if (onPrevious != null) ...[
              Expanded(
                child: OutlinedButton(
                  onPressed: onPrevious, // Trigger the previous action
                  child: const Text('Previous'),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: OutlinedButton(
                onPressed: onCancel,
                child: const Text('Cancel'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: PrimaryButton(
                text: 'Next',
                onPressed: onNext,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
