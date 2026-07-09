import 'package:equatable/equatable.dart';

abstract class RecipeListEvent extends Equatable {
  const RecipeListEvent();

  @override
  List<Object?> get props => [];
}

class FetchRecipesEvent extends RecipeListEvent {
  final String? query;
  final String? sortBy;
  final String? order;
  final String? tag;
  final String? meal;

  const FetchRecipesEvent({
    this.query,
    this.sortBy,
    this.order,
    this.tag,
    this.meal,
  });

  @override
  List<Object?> get props => [query, sortBy, order, tag, meal];
}
