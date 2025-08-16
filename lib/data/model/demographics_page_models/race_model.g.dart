// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'race_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RaceModel _$RaceModelFromJson(Map<String, dynamic> json) => RaceModel(
  isAmericanIndian: json['isAmericanIndian'] as bool,
  tribeName: json['tribeName'] as String,
  isAsianIndian: json['isAsianIndian'] as bool,
  isChinese: json['isChinese'] as bool,
  isFilipino: json['isFilipino'] as bool,
  isKorean: json['isKorean'] as bool,
);

Map<String, dynamic> _$RaceModelToJson(RaceModel instance) => <String, dynamic>{
  'isAmericanIndian': instance.isAmericanIndian,
  'tribeName': instance.tribeName,
  'isAsianIndian': instance.isAsianIndian,
  'isChinese': instance.isChinese,
  'isFilipino': instance.isFilipino,
  'isKorean': instance.isKorean,
};
