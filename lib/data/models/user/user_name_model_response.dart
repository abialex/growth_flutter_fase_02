import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_name_model_response.freezed.dart';
part 'user_name_model_response.g.dart';

@freezed
class UserNameModelResponse with _$UserNameModelResponse {
  const factory UserNameModelResponse({
    required String firstname,
    required String lastname,
  }) = _UserNameModelResponse;

  factory UserNameModelResponse.fromJson(Map<String, dynamic> json) =>
      _$UserNameModelResponseFromJson(json);
}
