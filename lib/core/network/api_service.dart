import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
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






  // Future<Response> uploadFiles({
  //   required String endPoint,
  //   List<File>? files,
  //   List<Uint8List>? uint8Lists,
  //   Map<String, dynamic>? data,
  //   Options? options,
  //   bool requiresToken = true,
  //   ProgressCallback? onSendProgress,
  // }) async {
  //   List<MultipartFile> multipartFiles = [];
  //
  //   // Handle File list
  //   if (files != null) {
  //     for (var file in files) {
  //       String fileName = file.path.split('/').last;
  //       multipartFiles.add(
  //         await MultipartFile.fromFile(file.path, filename: fileName),
  //       );
  //     }
  //   }
  //
  //   // Handle Uint8List list
  //   if (uint8Lists != null) {
  //     for (int i = 0; i < uint8Lists.length; i++) {
  //       multipartFiles.add(
  //         MultipartFile.fromBytes(uint8Lists[i], filename: 'upload_$i.jpg'),
  //       );
  //     }
  //   }
  //
  //   FormData formData;
  //   if (endPoint.contains("upload-profile-photo")) {
  //     formData = FormData.fromMap({...?data, "photo": multipartFiles});
  //   } else {
  //     formData = FormData.fromMap({...?data, "images": multipartFiles});
  //   }
  //
  //   return await _dio.post(
  //     '${AppConstant.baseUrl}$endPoint',
  //     data: formData,
  //     options: _withOptions(options: options, requiresToken: requiresToken),
  //     onSendProgress: onSendProgress,
  //   );
  // }


}
