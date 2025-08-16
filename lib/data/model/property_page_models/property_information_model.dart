import 'package:json_annotation/json_annotation.dart';

part 'property_information_model.g.dart';

@JsonSerializable()
class PropertyInformationModel {
  PropertyInformationModel({required this.loanPurpose, required this.hasFoundHouse, required this.isHoa, required this.propertyType, required this.units, required this.propertyUse, required this.downPayment});

  final String loanPurpose;
  final bool hasFoundHouse;
  final bool isHoa;
  final String propertyType;
  final String units;
  final String propertyUse;
  final String downPayment;

  factory PropertyInformationModel.fromJson(Map<String, dynamic> json) => _$PropertyInformationModelFromJson(json);
  Map<String, dynamic> toJson() => _$PropertyInformationModelToJson(this);
}
