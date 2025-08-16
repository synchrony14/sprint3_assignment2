// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property_information_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PropertyInformationModel _$PropertyInformationModelFromJson(
  Map<String, dynamic> json,
) => PropertyInformationModel(
  loanPurpose: json['loanPurpose'] as String,
  hasFoundHouse: json['hasFoundHouse'] as bool,
  isHoa: json['isHoa'] as bool,
  propertyType: json['propertyType'] as String,
  units: json['units'] as String,
  propertyUse: json['propertyUse'] as String,
  downPayment: json['downPayment'] as String,
);

Map<String, dynamic> _$PropertyInformationModelToJson(
  PropertyInformationModel instance,
) => <String, dynamic>{
  'loanPurpose': instance.loanPurpose,
  'hasFoundHouse': instance.hasFoundHouse,
  'isHoa': instance.isHoa,
  'propertyType': instance.propertyType,
  'units': instance.units,
  'propertyUse': instance.propertyUse,
  'downPayment': instance.downPayment,
};
