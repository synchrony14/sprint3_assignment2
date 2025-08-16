import 'package:json_annotation/json_annotation.dart';

part 'previous_address_model.g.dart';

@JsonSerializable()
class PreviousAddressModel {
  PreviousAddressModel({required this.addressLine1, required this.aptUnitSuite, required this.city, required this.state, required this.zipCode, this.startDate, this.endDate});

  final String addressLine1;
  final String aptUnitSuite;
  final String city;
  final String state;
  final String zipCode;
  final String? startDate;
  final String? endDate;

  factory PreviousAddressModel.fromJson(Map<String, dynamic> json) => _$PreviousAddressModelFromJson(json);
  Map<String, dynamic> toJson() => _$PreviousAddressModelToJson(this);
}
