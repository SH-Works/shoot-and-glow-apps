import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/photographer.dart';
import '../../domain/usecases/get_photographer_by_id_usecase.dart';

part 'photographer_detail_state.dart';

@injectable
class PhotographerDetailCubit extends Cubit<PhotographerDetailState> {
  final GetPhotographerByIdUseCase _getPhotographerByIdUseCase;
  PhotographerDetailCubit(this._getPhotographerByIdUseCase)
      : super(const PhotographerDetailInitial());

  Future<void> loadPhotographer(String id) async {
    emit(const PhotographerDetailLoading());
    final result = await _getPhotographerByIdUseCase(PhotographerIdParams(id));
    result.fold(
      (failure) => emit(PhotographerDetailError(failure.message)),
      (p) => emit(PhotographerDetailLoaded(p)),
    );
  }
}
