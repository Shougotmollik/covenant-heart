import 'package:christian_dating_app/core/constants/credential.dart';
import 'package:dio/dio.dart';
import 'package:dio_refresh/dio_refresh.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'error_handle.dart';
import 'network_info.dart';

const String applicationJson = "application/json";
const String contentType = "content-type";
const String accept = "accept";
const int apiTimeOut = 20000;

class DioFactory {

  final NetworkInfo _networkInfo;
  final TokenManager tokenManager;

  DioFactory(this._networkInfo, this.tokenManager);


  Future<Dio> getDio() async {
    Dio dio = Dio();

    Map<String, String> headers = {
      contentType: applicationJson,
      accept: applicationJson,
    };

    dio.options = BaseOptions(
      baseUrl: AppCredentials.domain,
      headers: headers,
      receiveTimeout: const Duration(milliseconds: apiTimeOut),
      sendTimeout: const Duration(milliseconds: apiTimeOut),
      connectTimeout: const Duration(milliseconds: apiTimeOut),
      validateStatus: (status) {
        return status != null && (status >= 200 && status < 300 || status == 400);
      },
    );

    if (!kReleaseMode) {
      dio.interceptors.add(PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        request: true
      ));
    }


    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (await _networkInfo.isConnected) {
            return handler.next(options);
          } else {
            return handler.reject(
              DioException(
                requestOptions: options,
                response: Response(
                  requestOptions: options,
                  statusCode: ResponseCode.noInternetConnection,
                  statusMessage: ResponseMessage.noInternetConnection,
                ),
                error: ResponseMessage.noInternetConnection,
              ),
            );
          }
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final requiresToken = options.extra["requiresToken"] ?? true;
          if (requiresToken) {
            final token = tokenManager.accessToken;
            if (token != null) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          }
          return handler.next(options);
        },
      ),
    );



    // dio.interceptors.add(
    //   DioRefreshInterceptor(
    //     tokenManager: tokenManager,
    //     authHeader: (_) => {},
    //     shouldRefresh: (response) {
    //       final requiresToken = response?.requestOptions.extra["requiresToken"] ?? true;
    //       if (!requiresToken) return false;
    //       return response?.statusCode == 401;
    //     },
    //     onRefresh: (dio, tokenStore) async {
    //       final response = await dio.post('${AppConstant.baseUrl}/auth/refresh/', data: {
    //         'refresh_token': tokenStore.refreshToken,
    //       });
    //
    //       final newAccessToken = response.data['accessToken'];
    //
    //       tokenManager.setToken(
    //         TokenStore(
    //           accessToken: newAccessToken,
    //           refreshToken: tokenStore.refreshToken,
    //         ),
    //       );
    //
    //       return TokenStore(
    //         accessToken: newAccessToken,
    //         refreshToken: tokenStore.refreshToken,
    //       );
    //     },
    //   ),
    // );


    return dio;
  }
}