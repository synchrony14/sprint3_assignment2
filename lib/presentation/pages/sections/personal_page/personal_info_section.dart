import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sprint3_assignment2/core/widgets/personal_form_page/personal_form_fields.dart';

class PersonalInfoSection extends StatefulWidget {
  @override
  _PersonalInfoSectionState createState() => _PersonalInfoSectionState();
}

class _PersonalInfoSectionState extends State<PersonalInfoSection> {
  final TextEditingController ssnController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController middleNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController suffixController = TextEditingController();
  final TextEditingController dobController = TextEditingController();

  Future<void> _pickDateOfBirth(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1990, 1, 1),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        dobController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Personal Information",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 13, 28, 167),
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        PersonalFormFields(
          controller: ssnController,
          labelText: "Social Security Number",
          obscureText: true,
          suffixIcon: const Icon(Icons.visibility_off),
        ),
        const SizedBox(height: 4),
        PersonalFormFields(controller: firstNameController, labelText: "First Name"),
        const SizedBox(height: 4),
        PersonalFormFields(controller: middleNameController, labelText: "Middle Name"),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: PersonalFormFields(
                controller: lastNameController,
                labelText: "Last Name",
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              flex: 1,
              child: PersonalFormFields(
                controller: suffixController,
                labelText: "Suffix",
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () => _pickDateOfBirth(context),
          child: AbsorbPointer(
            child: PersonalFormFields(
              controller: dobController,
              labelText: "Date of Birth",
              readOnly: true,
              suffixIcon: const Icon(Icons.calendar_today, color: Colors.grey),
            ),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
