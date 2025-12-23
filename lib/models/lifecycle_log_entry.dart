/// 一条生命周期日志记录。
///
/// 之所以单独建模，是为了让 UI 和日志记录逻辑解耦：
/// - UI 只负责展示
/// - 业务组件只负责在对应生命周期“打点”
class LifecycleLogEntry {
  LifecycleLogEntry({
    required this.time,
    required this.category,
    required this.method,
    required this.detail,
  });

  /// 记录时间。
  final DateTime time;

  /// 分类：例如 `State` / `Widget` / `App`。
  final String category;

  /// 方法名：例如 `initState` / `dispose`。
  final String method;

  /// 详细说明（中文）。
  final String detail;

  String get formattedTime {
    final h = time.hour.toString().padLeft(2, '0');
    final m = time.minute.toString().padLeft(2, '0');
    final s = time.second.toString().padLeft(2, '0');
    final ms = time.millisecond.toString().padLeft(3, '0');
    return '$h:$m:$s.$ms';
  }
}
