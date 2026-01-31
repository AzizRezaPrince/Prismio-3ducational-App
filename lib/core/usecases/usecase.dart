import 'package:dartz/dartz.dart';
import '../errors/failures.dart';

/// Base use case interface
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// No parameters needed
class NoParams {
  const NoParams();
}

/// Pagination parameters
class PaginationParams {
  final int page;
  final int limit;
  final String? lastDocumentId;

  const PaginationParams({this.page = 1, this.limit = 20, this.lastDocumentId});
}
