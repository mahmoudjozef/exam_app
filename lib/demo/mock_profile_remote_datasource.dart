import 'package:exam_app/config/base_responce/base_responce.dart';
import 'package:exam_app/demo/demo_user_store.dart';
import 'package:exam_app/features/profile/data/datasource/remote/profile_remote_datasource.dart';
import 'package:exam_app/features/profile/data/models/dto/change_password_request.dart';
import 'package:exam_app/features/profile/data/models/dto/edit_profile_request.dart';
import 'package:exam_app/features/profile/data/models/dto/profile_user_model.dart';
import 'package:exam_app/features/profile/data/models/responses/change_password_response.dart';
import 'package:exam_app/features/profile/data/models/responses/logout_response.dart';
import 'package:exam_app/features/profile/data/models/responses/profile_response.dart';

class MockProfileRemoteDatasource implements ProfileRemoteDatasource {
  Future<void> _wait() => Future.delayed(const Duration(milliseconds: 400));

  @override
  Future<BaseResponse<ProfileResponse>> getProfileData() async {
    await _wait();
    return SuccessBaseResponse<ProfileResponse>(
      data: ProfileResponse(message: 'success', user: DemoUserStore.user),
    );
  }

  @override
  Future<BaseResponse<ProfileResponse>> editProfileData(
    EditProfileRequest request,
  ) async {
    await _wait();
    final old = DemoUserStore.user;
    DemoUserStore.user = ProfileUserModel(
      id: old.id,
      username: request.username ?? old.username,
      firstName: request.firstName ?? old.firstName,
      lastName: request.lastName ?? old.lastName,
      email: request.email ?? old.email,
      phone: request.phone ?? old.phone,
      role: old.role,
      isVerified: old.isVerified,
      createdAt: old.createdAt,
    );
    return SuccessBaseResponse<ProfileResponse>(
      data: ProfileResponse(message: 'success', user: DemoUserStore.user),
    );
  }

  @override
  Future<BaseResponse<ChangePasswordResponse>> changePassword(
    ChangePasswordRequest request,
  ) async {
    await _wait();
    return SuccessBaseResponse<ChangePasswordResponse>(
      data: const ChangePasswordResponse(
        message: 'success',
        token: 'demo-token',
      ),
    );
  }

  @override
  Future<BaseResponse<LogoutResponse>> logout() async {
    await _wait();
    return SuccessBaseResponse<LogoutResponse>(
      data: const LogoutResponse(message: 'success'),
    );
  }
}