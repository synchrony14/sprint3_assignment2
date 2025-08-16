import 'package:json_annotation/json_annotation.dart';

part 'personal_info_model.g.dart';

@JsonSerializable()
class PersonalInfoModel {
  PersonalInfoModel({required this.ssn, required this.firstName, required this.middleName, required this.lastName, required this.suffix, required this.dob});

  final String ssn;
  final String firstName;
  final String middleName;
  final String lastName;
  final String suffix;
  final String dob;

  factory PersonalInfoModel.fromJson(Map<String, dynamic> json) => _$PersonalInfoModelFromJson(json);
  Map<String, dynamic> toJson() => _$PersonalInfoModelToJson(this);
}
