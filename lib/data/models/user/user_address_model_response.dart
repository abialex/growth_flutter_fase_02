import 'package:freezed_annotation/freezed_annotation.dart';

import 'user_geolocation_model_response.dart';

part 'user_address_model_response.freezed.dart';
part 'user_address_model_response.g.dart';

@freezed
class UserAddressModelResponse with _$UserAddressModelResponse {
  const factory UserAddressModelResponse({
    required String city,
    required String street,
    required int number,
    required String zipcode,
    required UserGeolocationModelResponse geolocation,
  }) = _UserAddressModelResponse;

  factory UserAddressModelResponse.fromJson(Map<String, dynamic> json) =>
      _$UserAddressModelResponseFromJson(json);
}
