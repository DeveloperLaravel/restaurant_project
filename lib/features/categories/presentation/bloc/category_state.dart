import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/category.dart';

part 'category_state.freezed.dart';

enum CategoryStatus {
  initial,
  loading,
  ready,
  failure,
}

@freezed
abstract class CategoryState with _$CategoryState {
  const factory CategoryState({
    @Default(CategoryStatus.initial) CategoryStatus status,
    @Default(<Category>[]) List<Category> categories,
    @Default(<Category>[]) List<Category> visibleCategories,
    @Default('') String searchQuery,
    @Default(false) bool isMutating,
    String? message,
    String? errorMessage,
  }) = _CategoryState;
}
