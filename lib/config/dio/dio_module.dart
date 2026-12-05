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
        onError: (error, handler) {
          if (error.response?.statusCode == 401) {
            tokenMang.clearCurrentToken();
          }
          return handler.next(error);
        },

        // onRequest: (options, handler) async {
        //   String? token;

        //   if (tokenMang.hasActiveToken()) {
        //     token = tokenMang.readCurrentToken();
        //   } else {
        //     token = await localDatasource.getToken();
        //     if (token != null && token.isNotEmpty) {
        //       tokenMang.saveCurrentToken(token);
        //     }
        //   }

        //   if (token != null && token.isNotEmpty) {
        //     options.headers['Authorization'] = token;
        //   }

        //   handler.next(options);
        // },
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

          // توكن مؤقت للتجربة فقط لو مفيش توكن متخزن
          const tempToken =
              "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjZhZmNiYjM1MjQ4OGZlNjhjZTlkMWM5OSIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzk2MDk3MjYwfQ.qNlSvLUYB_NcE84y1EUYKXyMOF0ORo7OJzvm1jj5KW8";
          final effectiveToken = (token != null && token.isNotEmpty)
              ? token
              : tempToken;

          if (effectiveToken.isNotEmpty) {
            final cleanToken = effectiveToken.replaceFirst(
              RegExp(r'^Bearer\s+'),
              '',
            );
            options.headers['token'] = cleanToken;
          }

          handler.next(options);
        },
      ),
    );

    return dio;
  }
}
