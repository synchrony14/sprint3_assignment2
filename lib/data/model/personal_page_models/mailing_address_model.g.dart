// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mailing_address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MailingAddressModel _$MailingAddressModelFromJson(Map<String, dynamic> json) =>
    MailingAddressModel(
      addressLine1: json['addressLine1'] as String,
      aptUnitSuite: json['aptUnitSuite'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      zipCode: json['zipCode'] as String,
    );

Map<String, dynamic> _$MailingAddressModelToJson(
  MailingAddressModel instance,
) => <String, dynamic>{
  'addressLine1': instance.addressLine1,
  'aptUnitSuite': instance.aptUnitSuite,
  'city': instance.city,
  'state': instance.state,
  'zipCode': instance.zipCode,
};
