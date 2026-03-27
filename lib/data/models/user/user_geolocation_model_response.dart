import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_geolocation_model_response.freezed.dart';
part 'user_geolocation_model_response.g.dart';

@freezed
class UserGeolocationModelResponse with _$UserGeolocationModelResponse {
  const factory UserGeolocationModelResponse({
    required String lat,
    required String long,
  }) = _UserGeolocationModelResponse;

  factory UserGeolocationModelResponse.fromJson(Map<String, dynamic> json) =>
      _$UserGeolocationModelResponseFromJson(json);
}
