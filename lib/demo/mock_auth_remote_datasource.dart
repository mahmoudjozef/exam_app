import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/demo/demo_user_store.dart';
import 'package:exam_app/features/auth/data/datasources/remote/auth_remote_datasource.dart';
import 'package:exam_app/features/auth/data/models/dto/login_request_model.dart';
import 'package:exam_app/features/auth/data/models/dto/user_model.dart';
import 'package:exam_app/features/auth/data/models/responses/auth_response_model.dart';
import 'package:exam_app/features/auth/data/models/responses/signup_request_model.dart';
import 'package:exam_app/features/profile/data/models/dto/profile_user_model.dart';

class MockAuthRemoteDatasource implements AuthRemoteDatasource {
  Future<void> _wait() => Future.delayed(const Duration(milliseconds: 500));

  @override
  Future<BaseResponse<AuthResponse>> signup(SignupRequest request) async {
    await _wait();
    DemoUserStore.user = ProfileUserModel(
      id: 'demo-user-1',
      username: request.username,
      firstName: request.firstName,
      lastName: request.lastName,
      email: request.email,
      phone: request.phone,
      role: 'user',
      isVerified: true,
      createdAt: DateTime.now().toIso8601String(),
    );
    return SuccessBaseResponse<AuthResponse>(data: _authResponse('success'));
  }

  @override
  Future<BaseResponse<AuthResponse>> login(LoginRequestModel loginRequest) async {
    await _wait();
    final old = DemoUserStore.user;
    DemoUserStore.user = ProfileUserModel(
      id: old.id,
      username: old.username,
      firstName: old.firstName,
      lastName: old.lastName,
      email: loginRequest.email, // any email works in the demo
      phone: old.phone,
      role: old.role,
      isVerified: old.isVerified,
      createdAt: old.createdAt,
    );
    return SuccessBaseResponse<AuthResponse>(data: _authResponse('success'));
  }

  AuthResponse _authResponse(String message) {
    final u = DemoUserStore.user;
    return AuthResponse(
      message: message,
      token: 'demo-token',
      user: User(
        id: u.id ?? '',
        username: u.username ?? '',
        firstName: u.firstName ?? '',
        lastName: u.lastName ?? '',
        email: u.email ?? '',
        phone: u.phone ?? '',
        role: u.role ?? 'user',
        isVerified: u.isVerified ?? true,
        createdAt: u.createdAt ?? '',
      ),
    );
  }
}