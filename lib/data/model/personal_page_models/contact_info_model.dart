import 'package:json_annotation/json_annotation.dart';

part 'contact_info_model.g.dart';

@JsonSerializable()
class ContactInfoModel {
  ContactInfoModel({required this.phone, required this.email});

  final String phone;
  final String email;

  factory ContactInfoModel.fromJson(Map<String, dynamic> json) => _$ContactInfoModelFromJson(json);
  Map<String, dynamic> toJson() => _$ContactInfoModelToJson(this);
}
