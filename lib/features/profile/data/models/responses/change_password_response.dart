import 'package:equatable/equatable.dart';
import 'package:exam_app/features/profile/domain/entities/change_password_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'change_password_response.g.dart';

@JsonSerializable()
class ChangePasswordResponse extends Equatable {
  @JsonKey(name: 'message')
  final String? message;

  @JsonKey(name: 'token')
  final String? token;

  const ChangePasswordResponse({this.message, this.token});

  factory ChangePasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ChangePasswordResponseToJson(this);

  @override
  List<Object?> get props => [message, token];

  ChangePasswordEntity toDomain() {
    return ChangePasswordEntity(message: message, token: token);
  }
}
