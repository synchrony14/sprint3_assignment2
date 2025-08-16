// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dependent_age_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DependentAgeModel _$DependentAgeModelFromJson(Map<String, dynamic> json) =>
    DependentAgeModel(
      dependentAges: (json['dependentAges'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$DependentAgeModelToJson(DependentAgeModel instance) =>
    <String, dynamic>{'dependentAges': instance.dependentAges};
