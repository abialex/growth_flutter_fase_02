import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_model_response.freezed.dart';
part 'auth_model_response.g.dart';

@freezed
class AuthModelResponse with _$AuthModelResponse {
  const factory AuthModelResponse({
    required String token,
  }) = _AuthModelResponse;

  factory AuthModelResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthModelResponseFromJson(json);
}
