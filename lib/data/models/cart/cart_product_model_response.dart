import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_product_model_response.freezed.dart';
part 'cart_product_model_response.g.dart';

@freezed
class CartProductModelResponse with _$CartProductModelResponse {
  const factory CartProductModelResponse({
    required int productId,
    required int quantity,
  }) = _CartProductModelResponse;

  factory CartProductModelResponse.fromJson(Map<String, dynamic> json) =>
      _$CartProductModelResponseFromJson(json);
}
