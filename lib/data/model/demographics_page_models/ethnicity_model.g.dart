// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ethnicity_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EthnicityModel _$EthnicityModelFromJson(Map<String, dynamic> json) =>
    EthnicityModel(
      isHispanicLatino: json['isHispanicLatino'] as bool,
      isMexican: json['isMexican'] as bool,
      isPuertoRican: json['isPuertoRican'] as bool,
      isCuban: json['isCuban'] as bool,
      isOtherOrigin: json['isOtherOrigin'] as bool,
      otherEthnicity: json['otherEthnicity'] as String?,
      notHispanicLatino: json['notHispanicLatino'] as bool,
      preferNotToDiscloseEthnicity:
          json['preferNotToDiscloseEthnicity'] as bool,
    );

Map<String, dynamic> _$EthnicityModelToJson(EthnicityModel instance) =>
    <String, dynamic>{
      'isHispanicLatino': instance.isHispanicLatino,
      'isMexican': instance.isMexican,
      'isPuertoRican': instance.isPuertoRican,
      'isCuban': instance.isCuban,
      'isOtherOrigin': instance.isOtherOrigin,
      'otherEthnicity': instance.otherEthnicity,
      'notHispanicLatino': instance.notHispanicLatino,
      'preferNotToDiscloseEthnicity': instance.preferNotToDiscloseEthnicity,
    };
