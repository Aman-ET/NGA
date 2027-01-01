import 'dart:collection';

import 'package:flutter/foundation.dart';

/// Reusable immutable state container for any asynchronously loaded list
/// section (Best Deals, Fresh from Farm, Categories, Banners, etc.).
///
/// Preserves existing [items] during refreshes and isolates loading/error
/// state per section so one failing API never blocks the rest of the screen.
@immutable
class AsyncSectionState<T> {
  final List<T> items;
  final bool isLoading;
  final String? errorMessage;

  const AsyncSectionState({
    this.items = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  UnmodifiableListView<T> get unmodifiableItems => UnmodifiableListView(items);

  AsyncSectionState<T> loading() => AsyncSectionState<T>(
        items: items,
        isLoading: true,
        errorMessage: null,
      );

  AsyncSectionState<T> data(List<T> nextItems) => AsyncSectionState<T>(
        items: nextItems,
        isLoading: false,
        errorMessage: null,
      );

  AsyncSectionState<T> error(String message) => AsyncSectionState<T>(
        items: items,
        isLoading: false,
        errorMessage: message,
      );
}
