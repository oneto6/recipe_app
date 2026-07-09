import 'package:equatable/equatable.dart';

abstract class RecipeEvent extends Equatable {
  const RecipeEvent();

  @override
  List<Object> get props => [];
}

class FetchRecipesEvent extends RecipeEvent {}

class FetchRecipeDetailEvent extends RecipeEvent {
  final int id;
  const FetchRecipeDetailEvent(this.id);

  @override
  List<Object> get props => [id];
}
