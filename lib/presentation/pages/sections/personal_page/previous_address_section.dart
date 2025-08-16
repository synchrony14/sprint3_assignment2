import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sprint3_assignment2/core/widgets/personal_form_page/personal_form_fields.dart';

class PreviousAddressSection extends StatefulWidget {
  const PreviousAddressSection({Key? key}) : super(key: key);

  @override
  _PreviousAddressSectionState createState() => _PreviousAddressSectionState();
}

class _PreviousAddressSectionState extends State<PreviousAddressSection> {
  final TextEditingController previousAddressController = TextEditingController();
  final TextEditingController previousAptUnitSuiteController = TextEditingController();
  final TextEditingController previousCityController = TextEditingController();
  final TextEditingController previousStateController = TextEditingController();
  final TextEditingController previousZipCodeController = TextEditingController();
  DateTime? previousStartDate;
  DateTime? previousEndDate;

//Start Date Picker Section
  Future<void> _pickStartDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: previousStartDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != previousStartDate) {
      setState(() {
        previousStartDate = picked;
      });
    }
  }

//End Date Picker Section
  Future<void> _pickEndDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: previousEndDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != previousEndDate) {
      setState(() {
        previousEndDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Previous Address",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 13, 28, 167),
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 4),
        PersonalFormFields(controller: previousAddressController, labelText: "Address Line 1"),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(flex: 3, child: PersonalFormFields(controller: previousAptUnitSuiteController, labelText: "Apt/Unit/Suite")),
            const SizedBox(width: 4),
            Expanded(flex: 2, child: PersonalFormFields(controller: previousCityController, labelText: "City")),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(flex: 3, child: PersonalFormFields(controller: previousStateController, labelText: "State")),
            const SizedBox(width: 4),
            Expanded(flex: 2, child: PersonalFormFields(controller: previousZipCodeController, labelText: "Zip Code")),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              flex: 1,
              child: PersonalFormFields(
                labelText: "Start Date",
                hintText: previousStartDate != null ? DateFormat("MM/dd/yyyy").format(previousStartDate!) : "Select Date",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: _pickStartDate,
                ),
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              flex: 1,
              child: PersonalFormFields(
                labelText: "End Date",
                hintText: previousEndDate != null ? DateFormat("MM/dd/yyyy").format(previousEndDate!) : "Select Date",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: _pickEndDate,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
