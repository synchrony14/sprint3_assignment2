import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/core/widgets/personal_form_page/personal_form_fields.dart';

class MailingAddressSection extends StatefulWidget {
  @override
  _MailingAddressSectionState createState() => _MailingAddressSectionState();
}

class _MailingAddressSectionState extends State<MailingAddressSection> {
  bool _isMailingAddressSame = false;

  final TextEditingController mailingAddressLine1Controller = TextEditingController();
  final TextEditingController mailingAptUnitSuiteController = TextEditingController();
  final TextEditingController mailingCityController = TextEditingController();
  final TextEditingController mailingStateController = TextEditingController();
  final TextEditingController mailingZipCodeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Mailing Address",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 13, 28, 167),
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Mailing address is same as the current address?"),
            Switch(
              value: _isMailingAddressSame,
              onChanged: (bool value) {
                setState(() {
                  _isMailingAddressSame = value;
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (!_isMailingAddressSame) ...[
          PersonalFormFields(controller: mailingAddressLine1Controller, labelText: "Address Line 1"),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(flex: 3, child: PersonalFormFields(controller: mailingAptUnitSuiteController, labelText: "Apt/Unit/Suite")),
              const SizedBox(width: 4),
              Expanded(flex: 2, child: PersonalFormFields(controller: mailingCityController, labelText: "City")),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(flex: 3, child: PersonalFormFields(controller: mailingStateController, labelText: "State")),
              const SizedBox(width: 4),
              Expanded(flex: 2, child: PersonalFormFields(controller: mailingZipCodeController, labelText: "Zip Code")),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ],
    );
  }
}
