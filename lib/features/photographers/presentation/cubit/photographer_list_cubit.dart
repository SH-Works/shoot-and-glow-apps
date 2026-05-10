import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/photographer.dart';
import '../../domain/usecases/get_photographers_usecase.dart';

part 'photographer_list_state.dart';

@injectable
class PhotographerListCubit extends Cubit<PhotographerListState> {
  final GetPhotographersUseCase _getPhotographersUseCase;

  PhotographerListCubit(this._getPhotographersUseCase)
      : super(const PhotographerListInitial());

  Future<void> loadPhotographers({String? city, String? genre}) async {
    emit(const PhotographerListLoading());
    final result = await _getPhotographersUseCase(
      GetPhotographersParams(city: city, genre: genre),
    );
    result.fold(
      (failure) => emit(PhotographerListError(failure.message)),
      (list) => emit(PhotographerListLoaded(list)),
    );
  }
}
