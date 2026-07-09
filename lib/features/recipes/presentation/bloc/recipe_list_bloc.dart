import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/recipe_repository.dart';
import 'recipe_list_event.dart';
import 'recipe_list_state.dart';

class RecipeListBloc extends Bloc<RecipeListEvent, RecipeListState> {
  final RecipeRepository repository;

  RecipeListBloc({required this.repository}) : super(RecipeListInitial()) {
    on<FetchRecipesEvent>(_onFetchRecipes);
  }

  Future<void> _onFetchRecipes(FetchRecipesEvent event, Emitter<RecipeListState> emit) async {
    emit(RecipeListLoading());
    final result = await repository.getRecipes(
      query: event.query,
      sortBy: event.sortBy,
      order: event.order,
      tag: event.tag,
      meal: event.meal,
    );
    result.fold(
      (failure) => emit(RecipeListError(failure.message)),
      (data) => emit(RecipeListLoaded(data['recipes'] as List<dynamic>)),
    );
  }
}
