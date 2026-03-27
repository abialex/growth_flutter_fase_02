import 'package:dartz/dartz.dart';
import 'package:growth_flutter_fase_02/core/errors/failures.dart';
import 'package:network_manager/network_manager.dart';

mixin NetworkHandlerMixin {
  /// Ejecuta una llamada de red y maneja las excepciones automáticamente,
  /// devolviendo un [Either] con el resultado o un [Failure].
  Future<Either<Failure, T>> runNetworkCall<T>(Future<T> Function() call) async {
    try {
      final result = await call();
      return Right(result);
    } on AppNetworkException catch (e) {
      if (e is UnauthorizedException) {
        return Left(ServerFailure('No autorizado', code: e.statusCode));
      }
      if (e is BadRequestException) {
        try {} catch (e) {
          return Left(const ValidationFailure('Error de formato'));
        }
      }
      return Left(ServerFailure(e.message ?? 'Error de servidor', code: e.statusCode));
    } catch (e) {
      return Left(const ValidationFailure('error'));
    }
  }
}
