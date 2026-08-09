import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_event.freezed.dart';

@freezed
sealed class CategoryEvent with _$CategoryEvent {
  const factory CategoryEvent.loadRequested() = CategoryLoadRequested;

  const factory CategoryEvent.refreshRequested() = CategoryRefreshRequested;

  const factory CategoryEvent.searchChanged(String query) = CategorySearchChanged;

  const factory CategoryEvent.createRequested({
    required String name,
    required int sortOrder,
  }) = CategoryCreateRequested;

  const factory CategoryEvent.updateRequested({
    required int id,
    required String name,
    required int sortOrder,
  }) = CategoryUpdateRequested;

  const factory CategoryEvent.statusChanged({
    required int id,
    required bool isActive,
  }) = CategoryStatusChanged;

  const factory CategoryEvent.deleteRequested(int id) = CategoryDeleteRequested;

  const factory CategoryEvent.messageConsumed() = CategoryMessageConsumed;
}
