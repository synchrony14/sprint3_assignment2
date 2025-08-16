import 'package:json_annotation/json_annotation.dart';

part 'gender_model.g.dart';

@JsonSerializable()
class GenderModel {
  GenderModel({required this.sex});

  final String sex;

  factory GenderModel.fromJson(Map<String, dynamic> json) => _$GenderModelFromJson(json);
  Map<String, dynamic> toJson() => _$GenderModelToJson(this);
}
