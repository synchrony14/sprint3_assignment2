import 'package:json_annotation/json_annotation.dart';

part 'race_model.g.dart';

@JsonSerializable()
class RaceModel {
  RaceModel({required this.isAmericanIndian, required this.tribeName, required this.isAsianIndian, required this.isChinese, required this.isFilipino, required this.isKorean});

  final bool isAmericanIndian;
  final String tribeName;
  final bool isAsianIndian;
  final bool isChinese;
  final bool isFilipino;
  final bool isKorean;

  factory RaceModel.fromJson(Map<String, dynamic> json) => _$RaceModelFromJson(json);
  Map<String, dynamic> toJson() => _$RaceModelToJson(this);
}
