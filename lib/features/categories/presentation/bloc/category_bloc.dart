import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/category.dart';
import '../../domain/usecases/add_category.dart';
import '../../domain/usecases/delete_category.dart';
import '../../domain/usecases/get_categories.dart';
import '../../domain/usecases/toggle_category_status.dart';
import '../../domain/usecases/update_category.dart';
import 'category_event.dart';
import 'category_state.dart';

@injectable
class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  CategoryBloc(
    this._getCategories,
    this._addCategory,
    this._updateCategory,
    this._toggleCategoryStatus,
    this._deleteCategory,
  ) : super(const CategoryState()) {
    on<CategoryLoadRequested>(_onLoadRequested);
    on<CategoryRefreshRequested>(_onRefreshRequested);
    on<CategorySearchChanged>(_onSearchChanged);
    on<CategoryCreateRequested>(_onCreateRequested);
    on<CategoryUpdateRequested>(_onUpdateRequested);
    on<CategoryStatusChanged>(_onStatusChanged);
    on<CategoryDeleteRequested>(_onDeleteRequested);
    on<CategoryMessageConsumed>(_onMessageConsumed);
  }

  final GetCategories _getCategories;
  final AddCategory _addCategory;
  final UpdateCategory _updateCategory;
  final ToggleCategoryStatus _toggleCategoryStatus;
  final DeleteCategory _deleteCategory;

  Future<void> _onLoadRequested(
    CategoryLoadRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(
      status: CategoryStatus.loading,
      errorMessage: null,
      message: null,
    ));

    await _load(emit);
  }

  Future<void> _onRefreshRequested(
    CategoryRefreshRequested event,
    Emitter<CategoryState> emit,
  ) async {
    await _load(emit);
  }

  void _onSearchChanged(
    CategorySearchChanged event,
    Emitter<CategoryState> emit,
  ) {
    final query = event.query.trim().toLowerCase();
    emit(state.copyWith(
      searchQuery: event.query,
      visibleCategories: _filter(state.categories, query),
      message: null,
      errorMessage: null,
    ));
  }

  Future<void> _onCreateRequested(
    CategoryCreateRequested event,
    Emitter<CategoryState> emit,
  ) async {
    await _mutate(
      emit,
      action: () => _addCategory(
        name: event.name,
        sortOrder: event.sortOrder,
      ),
      successMessage: 'تمت إضافة التصنيف بنجاح',
    );
  }

  Future<void> _onUpdateRequested(
    CategoryUpdateRequested event,
    Emitter<CategoryState> emit,
  ) async {
    await _mutate(
      emit,
      action: () => _updateCategory(
        id: event.id,
        name: event.name,
        sortOrder: event.sortOrder,
      ),
      successMessage: 'تم تعديل التصنيف بنجاح',
    );
  }

  Future<void> _onStatusChanged(
    CategoryStatusChanged event,
    Emitter<CategoryState> emit,
  ) async {
    await _mutate(
      emit,
      action: () => _toggleCategoryStatus(
        id: event.id,
        isActive: event.isActive,
      ),
      successMessage: event.isActive
          ? 'تم تفعيل التصنيف'
          : 'تم إيقاف التصنيف',
    );
  }

  Future<void> _onDeleteRequested(
    CategoryDeleteRequested event,
    Emitter<CategoryState> emit,
  ) async {
    await _mutate(
      emit,
      action: () => _deleteCategory(event.id),
      successMessage: 'تم حذف التصنيف',
    );
  }

  void _onMessageConsumed(
    CategoryMessageConsumed event,
    Emitter<CategoryState> emit,
  ) {
    emit(state.copyWith(message: null, errorMessage: null));
  }

  Future<void> _load(Emitter<CategoryState> emit) async {
    try {
      final categories = await _getCategories();
      emit(state.copyWith(
        status: CategoryStatus.ready,
        categories: categories,
        visibleCategories: _filter(
          categories,
          state.searchQuery.trim().toLowerCase(),
        ),
        errorMessage: null,
      ));
    } catch (error) {
      emit(state.copyWith(
        status: CategoryStatus.failure,
        errorMessage: _errorText(error),
      ));
    }
  }

  Future<void> _mutate(
    Emitter<CategoryState> emit, {
    required Future<Object?> Function() action,
    required String successMessage,
  }) async {
    emit(state.copyWith(
      isMutating: true,
      message: null,
      errorMessage: null,
    ));

    try {
      await action();
      final categories = await _getCategories();
      emit(state.copyWith(
        status: CategoryStatus.ready,
        isMutating: false,
        categories: categories,
        visibleCategories: _filter(
          categories,
          state.searchQuery.trim().toLowerCase(),
        ),
        message: successMessage,
        errorMessage: null,
      ));
    } catch (error) {
      emit(state.copyWith(
        isMutating: false,
        errorMessage: _errorText(error),
      ));
    }
  }

  List<Category> _filter(List<Category> source, String query) {
    if (query.isEmpty) return source;
    return source
        .where((category) => category.name.toLowerCase().contains(query))
        .toList(growable: false);
  }

  String _errorText(Object error) {
    return error.toString().replaceFirst('Exception: ', '').trim();
  }
}
