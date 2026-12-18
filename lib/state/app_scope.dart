import 'package:flutter/material.dart';

import '../data/repository.dart';
import 'app_state.dart';

class AppScope extends InheritedNotifier<AppState> {
  final Repository repo;

  const AppScope({
    super.key,
    required AppState state,
    required this.repo,
    required super.child,
  }) : super(notifier: state);

  static AppState stateOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;

  static Repository repoOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.repo;
}
