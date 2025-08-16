import 'package:dio/dio.dart';
import 'package:sprint3_assignment2/data/model/application_models/application_model.dart';

class SubmitResponse {
  SubmitResponse({required this.otc, required this.bpUrl});
  final String otc;
  final String bpUrl;
}

class UserRepository {
  final Dio dio;
  UserRepository({required this.dio});
  Future<ApplicationModel> saveApplication(ApplicationModel application) async {
    try {
      final response = await dio.post('/application', data: application.toJson());

      if (response.statusCode == 200) {
        return ApplicationModel.fromJson(response.data);
      } else {
        throw Exception('Failed to save application');
      }
    } catch (e) {
      throw Exception('Error occurred while saving application: $e');
    }
  }

  Future<ApplicationModel> createApplication(ApplicationModel application) async {
    try {
      final response = await dio.post(
        '/application', 
        data: application.toJson(),
      );

      if (response.statusCode == 200) {
        return ApplicationModel.fromJson(response.data);
      } else {
        throw Exception('Failed to create application');
      }
    } catch (e) {
      throw Exception('Error occurred while creating application: $e');
    }
  }

  Future<SubmitResponse> submitApplication(ApplicationModel application) async {
    try {
      final response = await dio.post(
        '/application/submitapp',
        data: application.toJson(),
      );

      if (response.statusCode == 200) {
        return SubmitResponse(
          otc: response.data['otc'],
          bpUrl: response.data['bpUrl'],
        );
      } else {
        throw Exception('Failed to submit application');
      }
    } catch (e) {
      throw Exception('Error occurred while submitting application: $e');
    }
  }
}
