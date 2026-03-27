import 'package:freezed_annotation/freezed_annotation.dart';

import 'user_address_model_response.dart';
import 'user_name_model_response.dart';

part 'user_model_response.freezed.dart';
part 'user_model_response.g.dart';

@freezed
class UserModelResponse with _$UserModelResponse {
  const factory UserModelResponse({
    required int id,
    required String email,
    required String username,
    required String password,
    required UserNameModelResponse name,
    required UserAddressModelResponse address,
    required String phone,
  }) = _UserModelResponse;

  factory UserModelResponse.fromJson(Map<String, dynamic> json) =>
      _$UserModelResponseFromJson(json);
}
