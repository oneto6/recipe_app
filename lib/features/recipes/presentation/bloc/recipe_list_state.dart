import 'package:equatable/equatable.dart';

sealed class RecipeListState extends Equatable {
  const RecipeListState();

  @override
  List<Object> get props => [];
}

class RecipeListInitial extends RecipeListState {}

class RecipeListLoading extends RecipeListState {}

class RecipeListLoaded extends RecipeListState {
  final List<dynamic> recipes;
  const RecipeListLoaded(this.recipes);

  @override
  List<Object> get props => [recipes];
}

class RecipeListError extends RecipeListState {
  final String message;
  const RecipeListError(this.message);

  @override
  List<Object> get props => [message];
}
