import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/core/widgets/personal_form_page/personal_form_fields.dart';

class MilitaryServiceSection extends StatefulWidget {
  @override
  _MilitaryServiceSectionState createState() => _MilitaryServiceSectionState();
}

class _MilitaryServiceSectionState extends State<MilitaryServiceSection> {
  TextEditingController _expirationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Military Service Information",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 13, 28, 167),
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 4),
        PersonalFormFields(
          labelText: "Military Service Type",
          items: [
            DropdownMenuItem(value: "Active Duty", child: Text("Active Duty")),
            DropdownMenuItem(value: "Reserve", child: Text("Reserve")),
            DropdownMenuItem(value: "National Guard", child: Text("National Guard")),
          ],
          onChanged: (value) {
            setState(() {
            });
          },
        ),
        const SizedBox(height: 4),
        PersonalFormFields(
          labelText: "Expiration of term of service",
          hintText: "Select Date",
          controller: _expirationController,
          suffixIcon: IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () async {
              final pickedDate = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
              );
              if (pickedDate != null) {
                setState(() {
                  _expirationController.text = pickedDate.toLocal().toString().split(' ')[0];
                });
              }
            },
          ),
        ),
      ],
    );
  }
}
