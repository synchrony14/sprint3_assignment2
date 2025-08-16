import 'package:json_annotation/json_annotation.dart';

part 'bankruptcy_model.g.dart';

@JsonSerializable()
class BankruptcyModel {
  BankruptcyModel({required this.caseNumber, required this.chapter, required this.dischargedStatus, required this.closeDate});

  final String? caseNumber;
  final String? chapter;
  final String? dischargedStatus;
  final DateTime? closeDate;

  factory BankruptcyModel.fromJson(Map<String, dynamic> json) =>
      _$BankruptcyModelFromJson(json);
  Map<String, dynamic> toJson() => _$BankruptcyModelToJson(this);
}
