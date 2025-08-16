import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/core/widgets/personal_form_page/personal_form_fields.dart';
import 'package:sprint3_assignment2/data/model/property_page_models/property_information_model.dart';

class PropertyInformationSection extends StatefulWidget {
  const PropertyInformationSection({Key? key}) : super(key: key);

  @override
  _PropertyInformationSectionState createState() =>
      _PropertyInformationSectionState();
}

class _PropertyInformationSectionState
    extends State<PropertyInformationSection> {
  String? loanPurpose;
  bool hasFoundHouse = false;
  bool isHoa = false;
  String? propertyType;
  String? units;
  String? propertyUse;
  String? downPayment;

//Card Wrapper Section
  Widget _wrapInCard(Widget child) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: const EdgeInsets.symmetric(vertical: 0),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: child,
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
            "Property Information",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 13, 28, 167),
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 12),
          PersonalFormFields(
            labelText: "What is the purpose of your loan?",
            items: const [
              DropdownMenuItem(value: "Buy a Home", child: Text("Buy a Home")),
              DropdownMenuItem(value: "Refinance", child: Text("Refinance")),
              DropdownMenuItem(value: "Construction", child: Text("Construction")),
            ],
            value: loanPurpose,
            onChanged: (newValue) {
              setState(() {
                loanPurpose = newValue;
              });
            },
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(
                child: Text(
                  "Have you found the house you want to buy?",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Switch(
                value: hasFoundHouse,
                onChanged: (bool value) {
                  setState(() {
                    hasFoundHouse = value;
                  });
                },
                activeColor: Colors.green,
                inactiveTrackColor: Colors.grey,
                inactiveThumbColor: Colors.white,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Is the property part of a homeowners',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'association?',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              Switch(
                value: isHoa,
                onChanged: (bool value) {
                  setState(() {
                    isHoa = value;
                  });
                },
                activeColor: Colors.green,
                inactiveTrackColor: Colors.grey,
                inactiveThumbColor: Colors.white,
              ),
            ],
          ),
          const SizedBox(height: 12),
          PersonalFormFields(
            labelText: "What type of property are you looking for?",
            items: const [
              DropdownMenuItem(value: "Single Family", child: Text("Single Family")),
              DropdownMenuItem(value: "Condo", child: Text("Condo")),
              DropdownMenuItem(value: "Townhome", child: Text("Townhome")),
              DropdownMenuItem(value: "Multi-family", child: Text("Multi-family")),
            ],
            value: propertyType,
            onChanged: (newValue) {
              setState(() {
                propertyType = newValue;
              });
            },
          ),
          const SizedBox(height: 12),
          PersonalFormFields(
            labelText: "What is the number of units?",
            controller: TextEditingController(),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 12),
          PersonalFormFields(
            labelText: "How will this property be used?",
            items: const [
              DropdownMenuItem(value: "Primary Residence", child: Text("Primary Residence")),
              DropdownMenuItem(value: "Second Home", child: Text("Second Home")),
              DropdownMenuItem(value: "Investment", child: Text("Investment")),
            ],
            value: propertyUse,
            onChanged: (newValue) {
              setState(() {
                propertyUse = newValue;
              });
            },
          ),
          const SizedBox(height: 12),
          PersonalFormFields(
            labelText: "What is your estimated down payment?",
            controller: TextEditingController(),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              final propertyInformation = PropertyInformationModel(
                loanPurpose: loanPurpose ?? "",
                hasFoundHouse: hasFoundHouse,
                isHoa: isHoa,
                propertyType: propertyType ?? "",
                units: units ?? "",
                propertyUse: propertyUse ?? "",
                downPayment: downPayment ?? "",
              );
              print(propertyInformation.toJson());
            },
            child: const Text("Submit Property Information"),
          ),
        ],
      ),
    );
  }
}
