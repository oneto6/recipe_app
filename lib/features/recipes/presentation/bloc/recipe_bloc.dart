import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/recipe_repository.dart';
import 'recipe_event.dart';
import 'recipe_state.dart';

class RecipeBloc extends Bloc<RecipeEvent, RecipeState> {
  final RecipeRepository repository;

  RecipeBloc({required this.repository}) : super(RecipeInitial()) {
    on<FetchRecipesEvent>(_onFetchRecipes);
    on<FetchRecipeDetailEvent>(_onFetchRecipeDetail);
  }

  Future<void> _onFetchRecipes(FetchRecipesEvent event, Emitter<RecipeState> emit) async {
    emit(RecipeLoading());
    final result = await repository.getRecipes();
    result.fold(
      (failure) => emit(RecipeError(failure.message)),
      (data) => emit(RecipeLoaded(data['recipes'] as List<dynamic>)),
    );
  }

  Future<void> _onFetchRecipeDetail(FetchRecipeDetailEvent event, Emitter<RecipeState> emit) async {
    emit(RecipeLoading());
    final result = await repository.getRecipe(event.id);
    result.fold(
      (failure) => emit(RecipeError(failure.message)),
      (data) => emit(RecipeDetailLoaded(data)),
    );
  }
}
