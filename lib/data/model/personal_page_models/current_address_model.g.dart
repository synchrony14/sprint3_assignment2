// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentAddressModel _$CurrentAddressModelFromJson(Map<String, dynamic> json) =>
    CurrentAddressModel(
      housingStatus: json['housingStatus'] as String,
      monthlyRent: json['monthlyRent'] as String,
      startDate: json['startDate'] as String,
      occupancyType: json['occupancyType'] as String,
      addressLine1: json['addressLine1'] as String,
      aptUnitSuite: json['aptUnitSuite'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      zipCode: json['zipCode'] as String,
    );

Map<String, dynamic> _$CurrentAddressModelToJson(
  CurrentAddressModel instance,
) => <String, dynamic>{
  'housingStatus': instance.housingStatus,
  'monthlyRent': instance.monthlyRent,
  'startDate': instance.startDate,
  'occupancyType': instance.occupancyType,
  'addressLine1': instance.addressLine1,
  'aptUnitSuite': instance.aptUnitSuite,
  'city': instance.city,
  'state': instance.state,
  'zipCode': instance.zipCode,
};
