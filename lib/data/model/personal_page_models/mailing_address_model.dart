import 'package:json_annotation/json_annotation.dart';

part 'mailing_address_model.g.dart';

@JsonSerializable()
class MailingAddressModel {
  MailingAddressModel({required this.addressLine1, required this.aptUnitSuite, required this.city, required this.state, required this.zipCode});

  final String addressLine1;
  final String aptUnitSuite;
  final String city;
  final String state;
  final String zipCode;

  factory MailingAddressModel.fromJson(Map<String, dynamic> json) => _$MailingAddressModelFromJson(json);
  Map<String, dynamic> toJson() => _$MailingAddressModelToJson(this);
}
