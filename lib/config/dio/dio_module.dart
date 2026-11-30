import 'package:dio/dio.dart';
import 'package:exam_app/core/auth/token_manager.dart';
import 'package:exam_app/core/constants/app_endpoints.dart';
import 'package:exam_app/features/auth/data/datasources/local/auth_local_datasource.dart';
import 'package:injectable/injectable.dart';

@module
abstract class DioModule {
  @singleton
  Dio dio(TokenManager tokenMang, AuthLocalDatasource localDatasource) {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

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
            options.headers['Authorization'] = 'Bearer $token';
          }

          handler.next(options);
        },
      ),
    );

    return dio;
  }
}