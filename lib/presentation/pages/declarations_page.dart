import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sprint3_assignment2/presentation/pages/sections/declarations_page/declared_bankruptcy_section.dart';

class DeclarationsPage extends StatefulWidget {
  const DeclarationsPage({Key? key}) : super(key: key);

  @override
  State<DeclarationsPage> createState() => _DeclarationsPageState();
}

class _DeclarationsPageState extends State<DeclarationsPage> {
  final Map<String, bool> _answers = {
    "Occupying the property?": true,
    "Family relationship or business affiliation with the seller?": true,
    "Will the borrower apply for a mortgage on another property before closing?": true,
    "Subject property subject to lien that could take priority?": true,
    "Outstanding judgments against?": true,
    "Is the borrower party to a lawsuit?": true,
    "Completed short sale last 7 years?": true,
    "Declared bankruptcy in last 7 years?": true,
    "Owned a home in past 3 years?": true,
    "Using undisclosed funds from other party for cash to close?": false,
    "Co-signer or guarantor on undisclosed debt?": false,
    "Presently delinquent on federal debt?": false,
    "Conveyed deed in lieu last 7 years?": false,
    "Applying for other credit before closing?": false,
  };

  DateTime? _shortSaleDate;
  DateTime? _bankruptcyCloseDate;
  DateTime? _deedConveyedDate;
  String? _caseNumber = "12345";
  String? _chapter = "Chapter";
  String? _dischargedStatus = "Discharged";
  String? _priorUsage = "Primary Residence";
  String? _priorTitle = "Sole";
  TextEditingController _undisclosedFundsController = TextEditingController();

//Date Picker Section
  Future<void> _pickDate(BuildContext context, {bool isBankruptcy = false, bool isDeedConveyed = false}) async {
    final today = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: isBankruptcy
          ? (_bankruptcyCloseDate ?? today)
          : (isDeedConveyed ? (_deedConveyedDate ?? today) : (_shortSaleDate ?? today)),
      firstDate: DateTime(2000),
      lastDate: today,
    );
    if (picked != null) {
      setState(() {
        if (isBankruptcy) {
          _bankruptcyCloseDate = picked;
        } else if (isDeedConveyed) {
          _deedConveyedDate = picked;
        } else {
          _shortSaleDate = picked;
        }
      });
    }
  }

//Question Builder Section
  Widget _buildQuestion(String question, bool value, ValueChanged<bool> onChanged) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: Text(question, style: const TextStyle(fontSize: 16))),
            Switch(
              value: value,
              activeColor: Colors.white,
              activeTrackColor: const Color(0xFF3D5AFE),
              inactiveTrackColor: Colors.grey.shade400,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ..._answers.keys
            .where((q) =>
                q != "Declared bankruptcy in last 7 years?" &&
                q != "Owned a home in past 3 years?")
            .map((question) {
          return _buildQuestion(
            question,
            _answers[question] ?? false,
            (val) {
              setState(() {
                _answers[question] = val;
              });
            },
          );
        }).toList(),

//Short Sale Date
        if (_answers["Completed short sale last 7 years?"] ?? false)
          Card(
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: ListTile(
              title: const Text("Date short sale completed"),
              subtitle: Text(
                _shortSaleDate != null
                    ? DateFormat("MM/dd/yyyy").format(_shortSaleDate!)
                    : "Select date",
              ),
              trailing: IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () => _pickDate(context),
              ),
            ),
          ),

//Bankruptcy Section
        _buildQuestion(
          "Declared bankruptcy in last 7 years?",
          _answers["Declared bankruptcy in last 7 years?"] ?? false,
          (val) {
            setState(() {
              _answers["Declared bankruptcy in last 7 years?"] = val;
            });
          },
        ),
        if (_answers["Declared bankruptcy in last 7 years?"] ?? false)
          DeclaredBankruptcySection(
            caseNumber: _caseNumber,
            chapter: _chapter,
            dischargedStatus: _dischargedStatus,
            closeDate: _bankruptcyCloseDate,
            onAddBankruptcy: () {}),

//Home Ownership Section
        _buildQuestion(
          "Owned a home in past 3 years?",
          _answers["Owned a home in past 3 years?"] ?? false,
          (val) {
            setState(() {
              _answers["Owned a home in past 3 years?"] = val;
            });
          },
        ),
        if (_answers["Owned a home in past 3 years?"] ?? false)
          Card(
            margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 2,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Prior property usage",
                      contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    ),
                    value: _priorUsage,
                    items: const [
                      DropdownMenuItem(value: "Primary Residence", child: Text("Primary Residence")),
                      DropdownMenuItem(value: "Second Home", child: Text("Second Home")),
                      DropdownMenuItem(value: "Investment", child: Text("Investment")),
                    ],
                    onChanged: (val) {
                      setState(() {
                        _priorUsage = val;
                      });
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Prior property title held",
                      contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    ),
                    value: _priorTitle,
                    items: const [
                      DropdownMenuItem(value: "Sole", child: Text("Sole")),
                      DropdownMenuItem(value: "Joint", child: Text("Joint")),
                    ],
                    onChanged: (val) {
                      setState(() {
                        _priorTitle = val;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),

//Undisclosed Funds Section
        _buildQuestion(
          "Using undisclosed funds from other party for cash to close?",
          _answers["Using undisclosed funds from other party for cash to close?"] ?? false,
          (val) {
            setState(() {
              _answers["Using undisclosed funds from other party for cash to close?"] = val;
            });
          },
        ),
        if (_answers["Using undisclosed funds from other party for cash to close?"] ?? false)
          TextField(
            controller: _undisclosedFundsController,
            decoration: const InputDecoration(
              labelText: "Undisclosed borrowed funds amount",
              hintText: "\$0.00",
            ),
            keyboardType: TextInputType.number,
          ),

//Co-signer or Guarantor Section
        _buildQuestion(
          "Co-signer or guarantor on undisclosed debt?",
          _answers["Co-signer or guarantor on undisclosed debt?"] ?? false,
          (val) {
            setState(() {
              _answers["Co-signer or guarantor on undisclosed debt?"] = val;
            });
          },
        ),

//Presently Delinquent on Federal Debt Section
        _buildQuestion(
          "Presently delinquent on federal debt?",
          _answers["Presently delinquent on federal debt?"] ?? false,
          (val) {
            setState(() {
              _answers["Presently delinquent on federal debt?"] = val;
            });
          },
        ),

//Conveyed Deed in Lieu Section
        _buildQuestion(
          "Conveyed deed in lieu last 7 years?",
          _answers["Conveyed deed in lieu last 7 years?"] ?? false,
          (val) {
            setState(() {
              _answers["Conveyed deed in lieu last 7 years?"] = val;
            });
          },
        ),
        if (_answers["Conveyed deed in lieu last 7 years?"] ?? false)
          Card(
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: ListTile(
              title: const Text("Date deed in lieu conveyed"),
              subtitle: Text(
                _deedConveyedDate != null
                    ? DateFormat("MM/dd/yyyy").format(_deedConveyedDate!)
                    : "Select date",
              ),
              trailing: IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () => _pickDate(context, isDeedConveyed: true),
              ),
            ),
          ),

//Applying for Other Credit Section
        _buildQuestion(
          "Applying for other credit before closing?",
          _answers["Applying for other credit before closing?"] ?? false,
          (val) {
            setState(() {
              _answers["Applying for other credit before closing?"] = val;
            });
          },
        ),
      ],
    );
  }
}
