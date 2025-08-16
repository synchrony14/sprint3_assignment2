import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/demographics_page/gender_section.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/demographics_page/race_section.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/demographics_page/ethnicity_section.dart';

class DemographicsPage extends StatefulWidget {
  const DemographicsPage({Key? key}) : super(key: key);

  @override
  _DemographicsSectionState createState() => _DemographicsSectionState();
}

class _DemographicsSectionState extends State<DemographicsPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const EthnicitySection(),
        const SizedBox(height: 8),
        const RaceSection(), 
        const SizedBox(height: 8),
        const GenderSection(),
      ],
    );
  }
}
