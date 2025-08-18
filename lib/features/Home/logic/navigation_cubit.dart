// navigation_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';

/// Simple Cubit to hold and mutate the current bottom-nav index.
/// Keeps UI dumb and testable.
class NavigationCubit extends Cubit<int> {
  NavigationCubit() : super(0); // default to tab 0 (Chats)

  /// Set a specific tab index (0..3). No-op if same index.
  void setTab(int index) {
    if (index == state) return;
    emit(index);
  }
}
