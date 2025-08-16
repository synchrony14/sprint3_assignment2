import 'package:json_annotation/json_annotation.dart';

part 'housing_expenses_model.g.dart';

@JsonSerializable()
class HousingExpensesModel {
  HousingExpensesModel({required this.mortgage, required this.subordinateMortgage, required this.propertyTax, required this.hoaDues, required this.homeInsurance, required this.mortgageInsurance, required this.otherHousing, required this.totalHousingExpenses});

  final double mortgage;
  final double subordinateMortgage;
  final double propertyTax;
  final double hoaDues;
  final double homeInsurance;
  final double mortgageInsurance;
  final double otherHousing;
  final double totalHousingExpenses;

  factory HousingExpensesModel.fromJson(Map<String, dynamic> json) => _$HousingExpensesModelFromJson(json);
  Map<String, dynamic> toJson() => _$HousingExpensesModelToJson(this);
}
