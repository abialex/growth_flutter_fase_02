import 'package:freezed_annotation/freezed_annotation.dart';

import 'cart_product_model_response.dart';

part 'cart_model_response.freezed.dart';
part 'cart_model_response.g.dart';

@freezed
class CartModelResponse with _$CartModelResponse {
  const factory CartModelResponse({
    required int id,
    required int userId,
    required String date,
    required List<CartProductModelResponse> products,
  }) = _CartModelResponse;

  factory CartModelResponse.fromJson(Map<String, dynamic> json) =>
      _$CartModelResponseFromJson(json);
}
