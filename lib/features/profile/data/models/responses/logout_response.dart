import 'package:equatable/equatable.dart';
import 'package:exam_app/features/profile/domain/entities/logout_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'logout_response.g.dart';

@JsonSerializable()
class LogoutResponse extends Equatable {
  @JsonKey(name: 'message')
  final String? message;

  const LogoutResponse({this.message});

  factory LogoutResponse.fromJson(Map<String, dynamic> json) =>
      _$LogoutResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LogoutResponseToJson(this);

  @override
  List<Object?> get props => [message];

  LogoutEntity toDomain() {
    return LogoutEntity(message: message);
  }
}
