import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user_profile.dart';
import '../repositories/profile_repository.dart';

@injectable
class UpdateProfileUseCase implements UseCase<UserProfile, UpdateProfileParams> {
  final ProfileRepository _repository;
  UpdateProfileUseCase(this._repository);

  @override
  Future<Either<Failure, UserProfile>> call(UpdateProfileParams params) {
    return _repository.updateProfile(params.profile);
  }
}

class UpdateProfileParams extends Equatable {
  final UserProfile profile;
  const UpdateProfileParams(this.profile);

  @override
  List<Object> get props => [profile];
}
