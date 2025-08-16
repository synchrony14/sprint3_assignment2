// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'previous_address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PreviousAddressModel _$PreviousAddressModelFromJson(
  Map<String, dynamic> json,
) => PreviousAddressModel(
  addressLine1: json['addressLine1'] as String,
  aptUnitSuite: json['aptUnitSuite'] as String,
  city: json['city'] as String,
  state: json['state'] as String,
  zipCode: json['zipCode'] as String,
  startDate: json['startDate'] as String?,
  endDate: json['endDate'] as String?,
);

Map<String, dynamic> _$PreviousAddressModelToJson(
  PreviousAddressModel instance,
) => <String, dynamic>{
  'addressLine1': instance.addressLine1,
  'aptUnitSuite': instance.aptUnitSuite,
  'city': instance.city,
  'state': instance.state,
  'zipCode': instance.zipCode,
  'startDate': instance.startDate,
  'endDate': instance.endDate,
};
