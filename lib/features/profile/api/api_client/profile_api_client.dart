import 'package:exam_app/core/constants/app_endpoints.dart';
import 'package:exam_app/features/profile/data/models/dto/change_password_request.dart';
import 'package:exam_app/features/profile/data/models/dto/edit_profile_request.dart';
import 'package:exam_app/features/profile/data/models/responses/change_password_response.dart';
import 'package:exam_app/features/profile/data/models/responses/logout_response.dart';
import 'package:exam_app/features/profile/data/models/responses/profile_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:dio/dio.dart';
part 'profile_api_client.g.dart';

@RestApi(baseUrl: AppEndpoints.baseUrl)
@lazySingleton
abstract class ProfileApiClient {
  @factoryMethod
  factory ProfileApiClient(Dio dio) = _ProfileApiClient;

  @GET(AppEndpoints.getProfileData)
  Future<ProfileResponse> getProfileData();

  @PUT(AppEndpoints.editProfile)
  Future<ProfileResponse> editProfileData(@Body() EditProfileRequest request);

  @GET(AppEndpoints.logout)
  Future<LogoutResponse> logout();

  @PATCH(AppEndpoints.changePassword)
  Future<ChangePasswordResponse> changePassword(
    @Body() ChangePasswordRequest request,
  );
}
