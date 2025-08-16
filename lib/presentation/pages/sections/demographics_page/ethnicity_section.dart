import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/data/model/demographics_page_models/ethnicity_model.dart';

class EthnicitySection extends StatefulWidget {
  const EthnicitySection({Key? key}) : super(key: key);

  @override
  _EthnicitySectionState createState() => _EthnicitySectionState();
}

class _EthnicitySectionState extends State<EthnicitySection> {
  bool isHispanicLatino = false;
  bool isMexican = false;
  bool isPuertoRican = false;
  bool isCuban = false;
  bool isOtherOrigin = false;
  bool notHispanicLatino = false;
  bool preferNotToDiscloseEthnicity = false;

  final TextEditingController otherEthnicityController = TextEditingController();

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

  Widget _buildCheckboxRow(String label, bool value, ValueChanged<bool?> onChanged, {double indent = 0}) {
    return Padding(
      padding: EdgeInsets.only(left: indent),
      child: Row(
        children: [
          Checkbox(
            value: value,
            onChanged: onChanged,
          ),
          Expanded(child: Text(label)),
        ],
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
            "Ethnicity",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          _buildCheckboxRow("Hispanic or Latino", isHispanicLatino, (value) {
            setState(() {
              isHispanicLatino = value ?? false;
            });
          }),
          if (isHispanicLatino) ...[
            _buildCheckboxRow("Mexican", isMexican, (value) {
              setState(() {
                isMexican = value ?? false;
              });
            }, indent: 32),
            _buildCheckboxRow("Puerto Rican", isPuertoRican, (value) {
              setState(() {
                isPuertoRican = value ?? false;
              });
            }, indent: 32),
            _buildCheckboxRow("Cuban", isCuban, (value) {
              setState(() {
                isCuban = value ?? false;
              });
            }, indent: 32),
            _buildCheckboxRow("Other Hispanic or Latino - Enter Origin", isOtherOrigin, (value) {
              setState(() {
                isOtherOrigin = value ?? false;
              });
            }, indent: 32),

            if (isOtherOrigin)
              Padding(
                padding: const EdgeInsets.only(left: 32.0, right: 16.0, top: 4.0, bottom: 8.0),
                child: TextField(
                  controller: otherEthnicityController,
                  decoration: InputDecoration(
                    labelText: 'Please specify origin',
                    border: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF3D5AFE), width: 2),
                    ),
                    isDense: true,
                  ),
                ),
              ),
          ],
          _buildCheckboxRow("Not Hispanic or Latino", notHispanicLatino, (value) {
            setState(() {
              notHispanicLatino = value ?? false;
            });
          }),
          _buildCheckboxRow("Prefer not to disclose", preferNotToDiscloseEthnicity, (value) {
            setState(() {
              preferNotToDiscloseEthnicity = value ?? false;
            });
          }),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              final ethnicity = EthnicityModel(
                isHispanicLatino: isHispanicLatino,
                isMexican: isMexican,
                isPuertoRican: isPuertoRican,
                isCuban: isCuban,
                isOtherOrigin: isOtherOrigin,
                otherEthnicity: isOtherOrigin ? otherEthnicityController.text : null,
                notHispanicLatino: notHispanicLatino,
                preferNotToDiscloseEthnicity: preferNotToDiscloseEthnicity,
              );
              print(ethnicity.toJson());
            },
            child: const Text("Submit Ethnicity"),
          ),
        ],
      ),
    );
  }
}
