import 'package:json_annotation/json_annotation.dart';

part 'application_model.g.dart';

@JsonSerializable()
class ApplicationModel {
  ApplicationModel({this.loanOfficerId = 'maine', required this.ssn, required this.firstName, required this.lastName});

  final String loanOfficerId;
  final String ssn;
  final String firstName;
  final String lastName;

  factory ApplicationModel.empty() {
    return ApplicationModel(
      ssn: '',
      firstName: '',
      lastName: '',
    );
  }

  factory ApplicationModel.fromJson(Map<String, dynamic> json) => _$ApplicationModelFromJson(json);
  Map<String, dynamic> toJson() => _$ApplicationModelToJson(this);
}
