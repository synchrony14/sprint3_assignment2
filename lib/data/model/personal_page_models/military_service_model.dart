import 'package:json_annotation/json_annotation.dart';

part 'military_service_model.g.dart';

@JsonSerializable()
class MilitaryServiceModel {
  MilitaryServiceModel({required this.serviceType, required this.expirationDate});

  final String serviceType;
  final String expirationDate;

  factory MilitaryServiceModel.fromJson(Map<String, dynamic> json) => _$MilitaryServiceModelFromJson(json);
  Map<String, dynamic> toJson() => _$MilitaryServiceModelToJson(this);
}
