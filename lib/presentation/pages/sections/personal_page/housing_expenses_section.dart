import 'package:flutter/material.dart';
import 'package:sprint3_assignment2/core/widgets/personal_form_page/personal_form_fields.dart';

class MonthlyHousingExpensesSection extends StatefulWidget {
  const MonthlyHousingExpensesSection({Key? key}) : super(key: key);

  @override
  _MonthlyHousingExpensesSectionState createState() =>
      _MonthlyHousingExpensesSectionState();
}

class _MonthlyHousingExpensesSectionState
    extends State<MonthlyHousingExpensesSection> {
  final TextEditingController mortgageController = TextEditingController();
  final TextEditingController subordinateMortgageController =
      TextEditingController();
  final TextEditingController propertyTaxController = TextEditingController();
  final TextEditingController hoaDuesController = TextEditingController();
  final TextEditingController homeInsuranceController =
      TextEditingController();
  final TextEditingController mortgageInsuranceController =
      TextEditingController();
  final TextEditingController otherHousingController =
      TextEditingController();
  final TextEditingController totalHousingExpensesController =
      TextEditingController();

  void calculateTotalHousingExpenses() {
    final mortgage = double.tryParse(mortgageController.text) ?? 0.0;
    final subordinateMortgage =
        double.tryParse(subordinateMortgageController.text) ?? 0.0;
    final propertyTax = double.tryParse(propertyTaxController.text) ?? 0.0;
    final hoaDues = double.tryParse(hoaDuesController.text) ?? 0.0;
    final homeInsurance =
        double.tryParse(homeInsuranceController.text) ?? 0.0;
    final mortgageInsurance =
        double.tryParse(mortgageInsuranceController.text) ?? 0.0;
    final otherHousing = double.tryParse(otherHousingController.text) ?? 0.0;

    final total = mortgage +
        subordinateMortgage +
        propertyTax +
        hoaDues +
        homeInsurance +
        mortgageInsurance +
        otherHousing;

    setState(() {
      totalHousingExpensesController.text = total.toStringAsFixed(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Monthly Housing Expenses",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 13, 28, 167),
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: PersonalFormFields(
                    controller: mortgageController,
                    labelText: "Mortgage P&I",
                    onChanged: (_) => calculateTotalHousingExpenses(),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: PersonalFormFields(
                    controller: subordinateMortgageController,
                    labelText: "Subordinate Mortgage",
                    onChanged: (_) => calculateTotalHousingExpenses(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: PersonalFormFields(
                    controller: propertyTaxController,
                    labelText: "Property Tax",
                    onChanged: (_) => calculateTotalHousingExpenses(),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: PersonalFormFields(
                    controller: hoaDuesController,
                    labelText: "HOA Dues",
                    onChanged: (_) => calculateTotalHousingExpenses(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: PersonalFormFields(
                    controller: homeInsuranceController,
                    labelText: "Home Insurance",
                    onChanged: (_) => calculateTotalHousingExpenses(),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: PersonalFormFields(
                    controller: mortgageInsuranceController,
                    labelText: "Mortgage Insurance",
                    onChanged: (_) => calculateTotalHousingExpenses(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            PersonalFormFields(
              controller: otherHousingController,
              labelText: "Other Housing",
              onChanged: (_) => calculateTotalHousingExpenses(),
            ),
            const SizedBox(height: 4),
            PersonalFormFields(
              controller: totalHousingExpensesController,
              labelText: "Total Housing Expenses",
              readOnly: true,
            ),
          ],
        ),
      ),
    );
  }
}
