import 'package:json_annotation/json_annotation.dart';

part 'property_address_model.g.dart';

@JsonSerializable()
class PropertyAddressModel {
  PropertyAddressModel({required this.yearBuilt, required this.addressLine1, required this.aptUnitSuite, required this.city, required this.county, required this.state, required this.zipCode});

  final String yearBuilt;
  final String addressLine1;
  final String aptUnitSuite;
  final String city;
  final String county;
  final String state;
  final String zipCode;

  factory PropertyAddressModel.fromJson(Map<String, dynamic> json) => _$PropertyAddressModelFromJson(json);
  Map<String, dynamic> toJson() => _$PropertyAddressModelToJson(this);
}
