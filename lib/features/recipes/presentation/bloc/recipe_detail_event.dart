import 'package:equatable/equatable.dart';

abstract class RecipeDetailEvent extends Equatable {
  const RecipeDetailEvent();

  @override
  List<Object> get props => [];
}

class FetchRecipeDetailEvent extends RecipeDetailEvent {
  final int id;
  const FetchRecipeDetailEvent(this.id);

  @override
  List<Object> get props => [id];
}
