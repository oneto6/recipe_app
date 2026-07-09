import 'package:equatable/equatable.dart';

sealed class RecipeDetailState extends Equatable {
  const RecipeDetailState();

  @override
  List<Object> get props => [];
}

class RecipeDetailInitial extends RecipeDetailState {}

class RecipeDetailLoading extends RecipeDetailState {}

class RecipeDetailLoaded extends RecipeDetailState {
  final Map<String, dynamic> recipe;
  const RecipeDetailLoaded(this.recipe);

  @override
  List<Object> get props => [recipe];
}

class RecipeDetailError extends RecipeDetailState {
  final String message;
  const RecipeDetailError(this.message);

  @override
  List<Object> get props => [message];
}
