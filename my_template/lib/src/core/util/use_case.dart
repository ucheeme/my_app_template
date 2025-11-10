import 'package:equatable/equatable.dart';
import 'package:my_template/src/core/util/result.dart';

///
/// Called with Failure or some type of data representation.
///
mixin UseCase<Parameters, Data> {
  Future<Result<Data>> call(Parameters parameters);
}

///
/// No params if the data object is in local cache.
///
class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}
