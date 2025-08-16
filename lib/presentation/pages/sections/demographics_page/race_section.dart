import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/data/model/demographics_page_models/race_model.dart';

class RaceSection extends StatefulWidget {
  const RaceSection({Key? key}) : super(key: key);

  @override
  _RaceSectionState createState() => _RaceSectionState();
}

class _RaceSectionState extends State<RaceSection> {
  bool isAmericanIndian = false;
  bool isAsianIndian = false;
  bool isChinese = false;
  bool isFilipino = false;
  bool isKorean = false;

  final TextEditingController tribeNameController = TextEditingController();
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
            "Race",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          CheckboxListTile(
            title: const Text("American Indian or Alaska Native"),
            value: isAmericanIndian,
            onChanged: (bool? value) {
              setState(() {
                isAmericanIndian = value!;
              });
            },
          ),
          if (isAmericanIndian)
            TextField(
              controller: tribeNameController,
              decoration: const InputDecoration(
                labelText: 'Enter name of enrolled or principal tribe',
              ),
            ),

          CheckboxListTile(
            title: const Text("Asian"),
            value: isAsianIndian,
            onChanged: (bool? value) {
              setState(() {
                isAsianIndian = value!;
              });
            },
          ),
          if (isAsianIndian) const Text("Asian Indian"),
          CheckboxListTile(
            title: const Text("Chinese"),
            value: isChinese,
            onChanged: (bool? value) {
              setState(() {
                isChinese = value!;
              });
            },
          ),
          if (isChinese) const Text("Chinese"),
          CheckboxListTile(
            title: const Text("Filipino"),
            value: isFilipino,
            onChanged: (bool? value) {
              setState(() {
                isFilipino = value!;
              });
            },
          ),
          if (isFilipino) const Text("Filipino"),
          CheckboxListTile(
            title: const Text("Korean"),
            value: isKorean,
            onChanged: (bool? value) {
              setState(() {
                isKorean = value!;
              });
            },
          ),
          if (isKorean) const Text("Korean"),

          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              final raceData = RaceModel(
                isAmericanIndian: isAmericanIndian,
                tribeName: tribeNameController.text,
                isAsianIndian: isAsianIndian,
                isChinese: isChinese,
                isFilipino: isFilipino,
                isKorean: isKorean,
              );
              print(raceData.toJson());
            },
            child: const Text("Submit Race Data"),
          ),
        ],
      ),
    );
  }
}
