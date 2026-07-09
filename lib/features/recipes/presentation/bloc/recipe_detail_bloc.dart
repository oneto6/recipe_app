import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/recipe_repository.dart';
import 'recipe_detail_event.dart';
import 'recipe_detail_state.dart';

class RecipeDetailBloc extends Bloc<RecipeDetailEvent, RecipeDetailState> {
  final RecipeRepository repository;

  RecipeDetailBloc({required this.repository}) : super(RecipeDetailInitial()) {
    on<FetchRecipeDetailEvent>(_onFetchRecipeDetail);
  }

  Future<void> _onFetchRecipeDetail(FetchRecipeDetailEvent event, Emitter<RecipeDetailState> emit) async {
    emit(RecipeDetailLoading());
    final result = await repository.getRecipe(event.id);
    result.fold(
      (failure) => emit(RecipeDetailError(failure.message)),
      (data) => emit(RecipeDetailLoaded(data)),
    );
  }
}
