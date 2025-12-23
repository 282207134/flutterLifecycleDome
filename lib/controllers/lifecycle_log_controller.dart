import 'package:flutter/foundation.dart';

import '../models/lifecycle_log_entry.dart';

/// 生命周期日志控制器：负责收集日志并通知 UI。
///
/// 使用 `ValueNotifier` 的好处：
/// - 轻量、易理解
/// - 不依赖三方状态管理库
/// - 在学习项目中非常合适
class LifecycleLogController {
  LifecycleLogController({int maxEntries = 200}) : _maxEntries = maxEntries;

  final int _maxEntries;

  /// 日志列表（最新的在前）。
  final ValueNotifier<List<LifecycleLogEntry>> logs =
      ValueNotifier<List<LifecycleLogEntry>>(<LifecycleLogEntry>[]);

  void add({
    required String category,
    required String method,
    required String detail,
  }) {
    final entry = LifecycleLogEntry(
      time: DateTime.now(),
      category: category,
      method: method,
      detail: detail,
    );

    final next = <LifecycleLogEntry>[entry, ...logs.value];
    if (next.length > _maxEntries) {
      next.removeRange(_maxEntries, next.length);
    }

    logs.value = next;

    if (kDebugMode) {
      debugPrint('[生命周期][$category][$method] $detail');
    }
  }

  void clear() {
    logs.value = <LifecycleLogEntry>[];
  }

  void dispose() {
    logs.dispose();
  }
}
