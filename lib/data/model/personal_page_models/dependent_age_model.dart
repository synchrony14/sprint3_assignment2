import 'package:json_annotation/json_annotation.dart';

part 'dependent_age_model.g.dart';

@JsonSerializable()
class DependentAgeModel {
  DependentAgeModel({required this.dependentAges});

  final List<int> dependentAges;

  factory DependentAgeModel.fromJson(Map<String, dynamic> json) => _$DependentAgeModelFromJson(json);
  Map<String, dynamic> toJson() => _$DependentAgeModelToJson(this);
}
