// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'application_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApplicationModel _$ApplicationModelFromJson(Map<String, dynamic> json) =>
    ApplicationModel(
      loanOfficerId: json['loanOfficerId'] as String? ?? 'maine',
      ssn: json['ssn'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$ApplicationModelToJson(ApplicationModel instance) =>
    <String, dynamic>{
      'loanOfficerId': instance.loanOfficerId,
      'ssn': instance.ssn,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
