import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/data/model/demographics_page_models/gender_model.dart';

class GenderSection extends StatefulWidget {
  const GenderSection({Key? key}) : super(key: key);

  @override
  _SexSectionState createState() => _SexSectionState();
}

class _SexSectionState extends State<GenderSection> {
  String? _sexValue = 'Female';
  Widget _wrapInCard(Widget child) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: const EdgeInsets.symmetric(vertical: 8),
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
            "Gender",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          RadioListTile<String>(
            title: const Text("Female"),
            value: 'Female',
            groupValue: _sexValue,
            onChanged: (String? value) {
              setState(() {
                _sexValue = value;
              });
            },
          ),
          RadioListTile<String>(
            title: const Text("Male"),
            value: 'Male',
            groupValue: _sexValue,
            onChanged: (String? value) {
              setState(() {
                _sexValue = value;
              });
            },
          ),
          RadioListTile<String>(
            title: const Text("I do not wish to provide this information"),
            value: 'Prefer not to say',
            groupValue: _sexValue,
            onChanged: (String? value) {
              setState(() {
                _sexValue = value;
              });
            },
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              final genderData = GenderModel(sex: _sexValue ?? 'Prefer not to say');
              print(genderData.toJson());
            },
            child: const Text("Submit Gender Data"),
          ),
        ],
      ),
    );
  }
}
