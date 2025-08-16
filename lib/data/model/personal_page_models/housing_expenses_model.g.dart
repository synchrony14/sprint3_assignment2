// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'housing_expenses_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HousingExpensesModel _$HousingExpensesModelFromJson(
  Map<String, dynamic> json,
) => HousingExpensesModel(
  mortgage: (json['mortgage'] as num).toDouble(),
  subordinateMortgage: (json['subordinateMortgage'] as num).toDouble(),
  propertyTax: (json['propertyTax'] as num).toDouble(),
  hoaDues: (json['hoaDues'] as num).toDouble(),
  homeInsurance: (json['homeInsurance'] as num).toDouble(),
  mortgageInsurance: (json['mortgageInsurance'] as num).toDouble(),
  otherHousing: (json['otherHousing'] as num).toDouble(),
  totalHousingExpenses: (json['totalHousingExpenses'] as num).toDouble(),
);

Map<String, dynamic> _$HousingExpensesModelToJson(
  HousingExpensesModel instance,
) => <String, dynamic>{
  'mortgage': instance.mortgage,
  'subordinateMortgage': instance.subordinateMortgage,
  'propertyTax': instance.propertyTax,
  'hoaDues': instance.hoaDues,
  'homeInsurance': instance.homeInsurance,
  'mortgageInsurance': instance.mortgageInsurance,
  'otherHousing': instance.otherHousing,
  'totalHousingExpenses': instance.totalHousingExpenses,
};
