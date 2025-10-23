import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import '../../features/auth/data/model/complete_profile_model.dart';
import '../constants/credential.dart';
import 'error_handle.dart';
import 'network_info.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio);

  Options _withOptions({Options? options, bool requiresToken = true}) {
    final extra = Map<String, dynamic>.from(options?.extra ?? {});
    extra["requiresToken"] = requiresToken;
    return options?.copyWith(extra: extra) ?? Options(extra: extra);
  }

  Future<Response> get({
    required String endPoint,
    dynamic params,
    Options? options,
    bool requiresToken = true,
  }) async {
    return await _dio.get(
      '${AppCredentials.domain}$endPoint',
      queryParameters: params,
      options: _withOptions(options: options, requiresToken: requiresToken),
    );
  }

  Future<Response> post({
    required String endPoint,
    dynamic data,
    dynamic params,
    Options? options,
    bool requiresToken = true,
  }) async {
    return await _dio.post(
      '${AppCredentials.domain}$endPoint',
      data: data,
      queryParameters: params,
      options: _withOptions(options: options, requiresToken: requiresToken),
    );
  }

  Future<Response> put({
    required String endPoint,
    dynamic data,
    Options? options,
    bool requiresToken = true,
  }) async {
    return await _dio.put(
      '${AppCredentials.domain}$endPoint',
      data: data,
      options: _withOptions(options: options, requiresToken: requiresToken),
    );
  }

  Future<Response> delete({
    required String endPoint,
    Options? options,
    bool requiresToken = true,
  }) async {
    return await _dio.delete(
      '${AppCredentials.domain}$endPoint',
      options: _withOptions(options: options, requiresToken: requiresToken),
    );
  }

  Future<Response> uploadSingleImage({
    required String endPoint,
    required Uint8List imageByte,
    required String fieldName,
    bool requiresToken = true,
  }) async {

    final formData = FormData.fromMap({fieldName: await MultipartFile.fromBytes(imageByte,filename: 'image_${DateTime.now().millisecondsSinceEpoch}.jpg'),});

    return await _dio.post(
      '${AppCredentials.domain}$endPoint',
      data: formData,
      options: _withOptions(
        options: Options(contentType: 'multipart/form-data',),
        requiresToken: requiresToken,
      ),
    );
  }



  Future<Response> uploadMultipleImages({
    required String endPoint,
    required List<File> imageFile,
    required String fieldName,
    Map<String, dynamic>? additionalData,
    bool requiresToken = true,
  }) async {
    final Map<String, dynamic> formMap = {};
    if (additionalData != null) {
      formMap.addAll(additionalData);
    }

    formMap[fieldName] = [
      for (final file in imageFile)
        await MultipartFile.fromFile(
          file.path,
          filename: 'image_${DateTime.now().millisecondsSinceEpoch}.jpg',
        )
    ];

    final formData = FormData.fromMap(formMap);

    return await _dio.post(
      '${AppCredentials.domain}$endPoint',
      data: formData,
      options: _withOptions(
        options: Options(contentType: 'multipart/form-data'),
        requiresToken: requiresToken,
      ),
    );
  }


  Future<Response> submitCompleteProfile({
    required CompleteProfileModel profile,
    required String endPoint,
    bool requiresToken = true,
  }) async {
    final formData = await profile.toFormData();
    return await _dio.post(
      '${AppCredentials.domain}$endPoint',
      data: formData,
      options: _withOptions(
        options: Options(
          contentType: 'multipart/form-data',
        ),
        requiresToken: requiresToken,
      ),
    );
  }


}



extension CompleteProfileFormData on CompleteProfileModel {
  Future<FormData> toFormData() async {
    final formMap = <String, dynamic>{
      'user_id': userId,
      'profile_data': jsonEncode(profileData?.toJson()),
      'pre_date_questions_and_answers': jsonEncode(questionAndAnswer?.map((qa) => qa.toJson()).toList()),
    };

    if (verificationPhoto != null) {
      formMap['verification_photo'] = await MultipartFile.fromFile(
        verificationPhoto!.path,
        filename: verificationPhoto!.path.split('/').last,
      );
    }


    if (profilePhotos != null && profilePhotos!.isNotEmpty) {
      formMap['profile_photos'] = await Future.wait(
        profilePhotos!.map((file) async => MultipartFile.fromFile(
          file.path,
          filename: file.path.split('/').last,
        )),
      );
    }

    return FormData.fromMap(formMap);
  }
}
