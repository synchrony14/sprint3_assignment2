import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/core/widgets/personal_form_page/personal_form_fields.dart';

class ContactInfoSection extends StatelessWidget {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Contact Information",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 13, 28, 167),
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 4),
        PersonalFormFields(
          controller: phoneController,
          labelText: "Phone Number",
        ),
        const SizedBox(height: 4),
        PersonalFormFields(
          controller: emailController,
          labelText: "Email Address",
        ),
      ],
    );
  }
}
