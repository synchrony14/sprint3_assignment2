// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bankruptcy_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BankruptcyModel _$BankruptcyModelFromJson(Map<String, dynamic> json) =>
    BankruptcyModel(
      caseNumber: json['caseNumber'] as String?,
      chapter: json['chapter'] as String?,
      dischargedStatus: json['dischargedStatus'] as String?,
      closeDate: json['closeDate'] == null
          ? null
          : DateTime.parse(json['closeDate'] as String),
    );

Map<String, dynamic> _$BankruptcyModelToJson(BankruptcyModel instance) =>
    <String, dynamic>{
      'caseNumber': instance.caseNumber,
      'chapter': instance.chapter,
      'dischargedStatus': instance.dischargedStatus,
      'closeDate': instance.closeDate?.toIso8601String(),
    };
