
import 'package:dio/dio.dart';
import 'package:exam_app/core/auth/token_manager.dart';
import 'package:exam_app/core/constants/app_endpoints.dart';
import 'package:exam_app/features/auth/data/datasources/local/auth_local_datasource.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

@module
abstract class DioModule {
  @singleton
  Dio dio(
      TokenManager tokenMang,
      AuthLocalDatasource localDatasource,
      ) {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    // 1. Add Authentication Interceptor
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          String? token;

          if (tokenMang.hasActiveToken()) {
            token = tokenMang.readCurrentToken();
          } else {
            token = await localDatasource.getToken();

            if (token != null && token.isNotEmpty) {
              tokenMang.saveCurrentToken(token);
            }
          }

          if (token != null && token.isNotEmpty) {
            options.headers['token'] = token;
          }

          handler.next(options);
        },
      ),
    );

    // 2. Add Logger Interceptor
    dio.interceptors.add(
      PrettyDioLogger(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
        compact: true,
      ),
    );

    return dio;
  }
}
