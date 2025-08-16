import 'package:json_annotation/json_annotation.dart';

part 'ethnicity_model.g.dart';

@JsonSerializable()
class EthnicityModel {
  EthnicityModel({required this.isHispanicLatino, required this.isMexican, required this.isPuertoRican, required this.isCuban, required this.isOtherOrigin, this.otherEthnicity, required this.notHispanicLatino, required this.preferNotToDiscloseEthnicity});

  final bool isHispanicLatino;
  final bool isMexican;
  final bool isPuertoRican;
  final bool isCuban;
  final bool isOtherOrigin;
  final String? otherEthnicity;
  final bool notHispanicLatino;
  final bool preferNotToDiscloseEthnicity;

  factory EthnicityModel.fromJson(Map<String, dynamic> json) => _$EthnicityModelFromJson(json);
  Map<String, dynamic> toJson() => _$EthnicityModelToJson(this);
}
