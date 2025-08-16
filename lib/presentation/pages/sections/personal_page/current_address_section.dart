import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/core/widgets/personal_form_page/personal_form_fields.dart';

class CurrentAddressSection extends StatelessWidget {
  CurrentAddressSection({super.key});

  final TextEditingController housingStatusController = TextEditingController();
  final TextEditingController monthlyRentController = TextEditingController();
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController occupancyTypeController = TextEditingController();
  final TextEditingController addressLine1Controller = TextEditingController();
  final TextEditingController aptUnitSuiteController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController zipCodeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Current Address",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 13, 28, 167),
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        PersonalFormFields(
          controller: housingStatusController,
          labelText: "Housing Status",
          items: [
            DropdownMenuItem(value: "Rent", child: Text("Rent")),
            DropdownMenuItem(value: "Own", child: Text("Own")),
            DropdownMenuItem(value: "Other", child: Text("Other")),
          ],
          onChanged: (v) {},
        ),
        const SizedBox(height: 4),
        PersonalFormFields(controller: monthlyRentController, labelText: "Monthly Rent"),
        const SizedBox(height: 4),
        PersonalFormFields(
          controller: startDateController,
          labelText: "Start Date",
          suffixIcon: IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () {},
          ),
        ),
        const SizedBox(height: 4),
        PersonalFormFields(controller: occupancyTypeController, labelText: "Occupancy Type"),
        const SizedBox(height: 4),
        PersonalFormFields(controller: addressLine1Controller, labelText: "Address Line 1"),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: PersonalFormFields(controller: aptUnitSuiteController, labelText: "Apt/Unit/Suite"),
            ),
            const SizedBox(width: 4),
            Expanded(
              flex: 2,
              child: PersonalFormFields(controller: cityController, labelText: "City"),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(flex: 3, child: PersonalFormFields(controller: stateController, labelText: "State")),
            const SizedBox(width: 4),
            Expanded(flex: 2, child: PersonalFormFields(controller: zipCodeController, labelText: "Zip Code")),
          ],
        ),
      ],
    );
  }
}
