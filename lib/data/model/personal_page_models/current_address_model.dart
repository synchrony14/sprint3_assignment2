import 'package:json_annotation/json_annotation.dart';

part 'current_address_model.g.dart';

@JsonSerializable()
class CurrentAddressModel {
  CurrentAddressModel({required this.housingStatus, required this.monthlyRent, required this.startDate, required this.occupancyType, required this.addressLine1, required this.aptUnitSuite, required this.city, required this.state, required this.zipCode});

  final String housingStatus;
  final String monthlyRent;
  final String startDate;
  final String occupancyType;
  final String addressLine1;
  final String aptUnitSuite;
  final String city;
  final String state;
  final String zipCode;

  factory CurrentAddressModel.fromJson(Map<String, dynamic> json) => _$CurrentAddressModelFromJson(json);
  Map<String, dynamic> toJson() => _$CurrentAddressModelToJson(this);
}
