// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'military_service_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MilitaryServiceModel _$MilitaryServiceModelFromJson(
  Map<String, dynamic> json,
) => MilitaryServiceModel(
  serviceType: json['serviceType'] as String,
  expirationDate: json['expirationDate'] as String,
);

Map<String, dynamic> _$MilitaryServiceModelToJson(
  MilitaryServiceModel instance,
) => <String, dynamic>{
  'serviceType': instance.serviceType,
  'expirationDate': instance.expirationDate,
};
