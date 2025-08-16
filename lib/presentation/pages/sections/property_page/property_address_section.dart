import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/core/widgets/personal_form_page/personal_form_fields.dart';
import 'package:sprint3_assignment2/data/model/property_page_models/property_address_model.dart';

class PropertyAddressSection extends StatefulWidget {
  const PropertyAddressSection({Key? key}) : super(key: key);

  @override
  _PropertyAddressSectionState createState() => _PropertyAddressSectionState();
}

class _PropertyAddressSectionState extends State<PropertyAddressSection> {
  final TextEditingController yearBuiltController = TextEditingController();
  final TextEditingController addressLine1Controller = TextEditingController();
  final TextEditingController aptUnitSuiteController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController countyController = TextEditingController();
  final TextEditingController zipCodeController = TextEditingController();
  String? stateValue;

  static const double verticalSpacing = 12;
  static const double horizontalSpacing = 12;

  Widget _wrapInCard(Widget child) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _wrapInCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Property Address",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 13, 28, 167),
              fontSize: 16,
            ),
          ),
          const SizedBox(height: verticalSpacing),

//Property Year Built Section
          PersonalFormFields(
            controller: yearBuiltController,
            labelText: "What year was the property built?",
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: verticalSpacing),

//Address Line 1 Section
          PersonalFormFields(
            controller: addressLine1Controller,
            labelText: "Address Line 1",
          ),
          const SizedBox(height: verticalSpacing),

//Apt/Unit/Suite and City Section
          Row(
            children: [
              Expanded(
                child: PersonalFormFields(
                  controller: aptUnitSuiteController,
                  labelText: "Apt/Unit/Suite",
                ),
              ),
              const SizedBox(width: horizontalSpacing),
              Expanded(
                child: PersonalFormFields(
                  controller: cityController,
                  labelText: "City",
                ),
              ),
            ],
          ),
          const SizedBox(height: verticalSpacing),

//County and State Section
          Row(
            children: [
              Expanded(
                child: PersonalFormFields(
                  controller: countyController,
                  labelText: "County",
                ),
              ),
              const SizedBox(width: horizontalSpacing),
              Expanded(
                child: PersonalFormFields(
                  labelText: "State",
                  items: const [
                    DropdownMenuItem(value: "California", child: Text("California")),
                    DropdownMenuItem(value: "Texas", child: Text("Texas")),
                    DropdownMenuItem(value: "Florida", child: Text("Florida")),
                  ],
                  value: stateValue,
                  onChanged: (value) {
                    setState(() {
                      stateValue = value;
                    });
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: verticalSpacing),

//Zip Code Section
          PersonalFormFields(
            controller: zipCodeController,
            labelText: "Zip Code",
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: verticalSpacing * 1.5),

//Submit Button Section
          ElevatedButton(
            onPressed: () {
              final propertyAddress = PropertyAddressModel(
                yearBuilt: yearBuiltController.text,
                addressLine1: addressLine1Controller.text,
                aptUnitSuite: aptUnitSuiteController.text,
                city: cityController.text,
                county: countyController.text,
                state: stateValue ?? "",
                zipCode: zipCodeController.text,
              );
              print(propertyAddress.toJson());
            },
            child: const Text("Submit Property Address"),
          ),
        ],
      ),
    );
  }
}
