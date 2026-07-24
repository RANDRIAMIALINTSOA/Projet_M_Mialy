import 'package:flutter/material.dart';

// ─── États de navigation ───────────────────────────────────────────────────
enum EduView { moduleList, moduleDetail, lesson, quiz, functionalTest }

class EduPage {
  final EduView view;
  final String moduleId;
  final int lessonIndex;

  const EduPage({
    this.view = EduView.moduleList,
    this.moduleId = '',
    this.lessonIndex = 0,
  });

  EduPage copyWith({EduView? view, String? moduleId, int? lessonIndex}) {
    return EduPage(
      view: view ?? this.view,
      moduleId: moduleId ?? this.moduleId,
      lessonIndex: lessonIndex ?? this.lessonIndex,
    );
  }
}

// ─── Routeur global (stack) ────────────────────────────────────────────────
class EduNav {
  static final ValueNotifier<List<EduPage>> _stack = ValueNotifier([const EduPage()]);

  static ValueNotifier<List<EduPage>> get stack => _stack;
  static EduPage get current => _stack.value.last;

  static void push(EduPage page) {
    _stack.value = [..._stack.value, page];
  }

  static void pop() {
    if (_stack.value.length > 1) {
      _stack.value = _stack.value.sublist(0, _stack.value.length - 1);
    }
  }

  static void popToRoot() {
    _stack.value = [const EduPage()];
  }

  static bool get canPop => _stack.value.length > 1;
}
