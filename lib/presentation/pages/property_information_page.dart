import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/property_page/property_address_section.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/property_page/property_information_section.dart';

class PropertyInformationPage extends StatefulWidget {
  const PropertyInformationPage({Key? key}) : super(key: key);

  @override
  _PropertyInformationSectionState createState() =>
      _PropertyInformationSectionState();
}

class _PropertyInformationSectionState
    extends State<PropertyInformationPage> {
  String? loanPurpose;
  bool hasFoundHouse = false;
  bool isHoa = false;
  String? propertyType;
  String? units;
  String? propertyUse;
  String? downPayment;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16), 
      child: Column(
        children: [
          PropertyInformationSection(),
          SizedBox(height: 16),
          PropertyAddressSection(),
        ],
      ),
    );
  }
}
