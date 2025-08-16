import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sprint3_assignment2/data/model/declaration_page_models/bankruptcy_model.dart';

class DeclaredBankruptcySection extends StatelessWidget {
  final String? caseNumber;
  final String? chapter;
  final String? dischargedStatus;
  final DateTime? closeDate;
  final VoidCallback onAddBankruptcy;

  const DeclaredBankruptcySection({
    Key? key,
    required this.caseNumber,
    required this.chapter,
    required this.dischargedStatus,
    required this.closeDate,
    required this.onAddBankruptcy,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ListTile(
            title: Text(
              "Bankruptcy Details",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: Icon(Icons.more_vert),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Case number\n${caseNumber ?? '--'}"),
                Text("Bankruptcy chapter\n${chapter ?? '--'}"),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Dismissed or discharged\n${dischargedStatus ?? '--'}"),
                Text(
                  "Case close date\n${closeDate != null ? DateFormat("MM/dd/yyyy").format(closeDate!) : "--"}",
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Center(
              child: SizedBox(
                width: 200,
                child: TextButton.icon(
                  onPressed: onAddBankruptcy,
                  icon: const Icon(Icons.add),
                  label: const Text("Add Bankruptcy"),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color(0xFF3D5AFE),
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final bankruptcyData = BankruptcyModel(
                caseNumber: caseNumber,
                chapter: chapter,
                dischargedStatus: dischargedStatus,
                closeDate: closeDate,
              );
              print(bankruptcyData.toJson());
            },
            child: const Text("Submit Bankruptcy Data"),
          ),
        ],
      ),
    );
  }
}
