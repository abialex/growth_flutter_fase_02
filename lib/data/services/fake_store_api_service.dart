import 'package:dartz/dartz.dart';
import 'package:network_manager/network_manager.dart';

import '../../core/errors/failures.dart';
import '../../core/utils/network_handler_mixin.dart';
import '../models/auth/auth_model_response.dart';
import '../models/cart/cart_model_response.dart';
import '../models/user/user_model_response.dart';

class FakeStoreApiService with NetworkHandlerMixin {
  final AppNetworkClient _client;

  FakeStoreApiService(this._client);

  Future<Either<Failure, AuthModelResponse>> login({required String username, required String password}) => runNetworkCall(() async {
    final data = await _client.post('/auth/login', data: {'username': username, 'password': password});
    return AuthModelResponse.fromJson(data as Map<String, dynamic>);
  });

  Future<Either<Failure, List<CartModelResponse>>> getCarts() => runNetworkCall(() async {
    final data = await _client.get('/carts');
    return (data as List).map((e) => CartModelResponse.fromJson(e as Map<String, dynamic>)).toList();
  });

  Future<Either<Failure, List<UserModelResponse>>> getUsers() => runNetworkCall(() async {
    final data = await _client.get('/users');
    return (data as List).map((e) => UserModelResponse.fromJson(e as Map<String, dynamic>)).toList();
  });
}
