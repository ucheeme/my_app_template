import 'package:my_template/src/core/util/either.dart';
import 'package:my_template/src/core/util/failure.dart';
import 'package:my_template/src/core/util/result.dart';

///
/// A temporary solution until [Either] is refactored to use [Result] for better
/// clarity.
///
Result<T> eitherToResult<T>(Either<Failure, T> either) => either.fold(
      (failure) => ResultFailure(failure.message ?? 'Unknown Error'),
      ResultSuccess.new,
    );
