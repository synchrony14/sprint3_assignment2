// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property_address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PropertyAddressModel _$PropertyAddressModelFromJson(
  Map<String, dynamic> json,
) => PropertyAddressModel(
  yearBuilt: json['yearBuilt'] as String,
  addressLine1: json['addressLine1'] as String,
  aptUnitSuite: json['aptUnitSuite'] as String,
  city: json['city'] as String,
  county: json['county'] as String,
  state: json['state'] as String,
  zipCode: json['zipCode'] as String,
);

Map<String, dynamic> _$PropertyAddressModelToJson(
  PropertyAddressModel instance,
) => <String, dynamic>{
  'yearBuilt': instance.yearBuilt,
  'addressLine1': instance.addressLine1,
  'aptUnitSuite': instance.aptUnitSuite,
  'city': instance.city,
  'county': instance.county,
  'state': instance.state,
  'zipCode': instance.zipCode,
};
