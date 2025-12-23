import 'dart:async';

import 'package:flutter/material.dart';

import '../controllers/lifecycle_log_controller.dart';
import '../widgets/sections/app_lifecycle_observer_section.dart';
import '../widgets/sections/key_and_element_section.dart';
import '../widgets/sections/state_build_section.dart';
import '../widgets/sections/state_deactivate_section.dart';
import '../widgets/sections/state_did_change_dependencies_section.dart';
import '../widgets/sections/state_did_update_widget_section.dart';
import '../widgets/sections/state_dispose_section.dart';
import '../widgets/sections/state_init_state_section.dart';
import '../widgets/sections/state_mounted_section.dart';
import '../widgets/sections/state_reassemble_section.dart';
import '../widgets/sections/state_set_state_section.dart';
import '../widgets/sections/widget_lifecycle_overview_section.dart';

/// 核心演示组件：
///
/// - 这个组件本身就是一个 `StatefulWidget`
/// - 它会重写常见的生命周期方法，并把“发生了什么”记录到日志面板
/// - 生命周期的中文讲解内容拆分在 `lib/widgets/sections/` 下
class LifecycleDemoBody extends StatefulWidget {
  const LifecycleDemoBody({
    super.key,
    required this.title,
    required this.logController,
  });

  /// 来自父组件的配置：用于演示 `didUpdateWidget`。
  final String title;

  /// 日志控制器由更上层创建并持有，便于跨 State 观察完整过程。
  final LifecycleLogController logController;

  @override
  State<LifecycleDemoBody> createState() => _LifecycleDemoBodyState();
}

class _LifecycleDemoBodyState extends State<LifecycleDemoBody>
    with WidgetsBindingObserver {
  int _counter = 0;
  int _buildCount = 0;

  bool _isFirstDependenciesCall = true;
  Timer? _asyncTimer;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    widget.logController.add(
      category: 'State',
      method: 'initState',
      detail: '首次插入 Widget 树时调用（只会一次）。适合做一次性初始化、订阅、创建控制器等。',
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    widget.logController.add(
      category: 'State',
      method: 'didChangeDependencies',
      detail: _isFirstDependenciesCall
          ? '首次调用：发生在 initState 之后、第一次 build 之前。常用于依赖 InheritedWidget 的初始化（如 Theme.of）。'
          : '再次调用：依赖的 InheritedWidget 发生变化（例如父级切换 Theme），或当前 State 在树中位置变化。',
    );

    _isFirstDependenciesCall = false;
  }

  @override
  void didUpdateWidget(covariant LifecycleDemoBody oldWidget) {
    super.didUpdateWidget(oldWidget);

    final changed = widget.title != oldWidget.title;

    widget.logController.add(
      category: 'State',
      method: 'didUpdateWidget',
      detail: changed
          ? '父组件重建导致配置变化：title 从“${oldWidget.title}”变为“${widget.title}”。可在此对比新旧参数并做增量更新。'
          : '父组件重建，但配置未变化：didUpdateWidget 仍可能被调用（取决于父组件的 rebuild 逻辑）。',
    );
  }

  @override
  void reassemble() {
    super.reassemble();

    widget.logController.add(
      category: 'State',
      method: 'reassemble',
      detail: '开发模式热重载触发。适合在调试时重新加载某些资源或重置临时状态。',
    );
  }

  @override
  void activate() {
    super.activate();

    widget.logController.add(
      category: 'State',
      method: 'activate',
      detail: '当 State 从“未挂载”变回“挂载”时调用。常见于：被临时移除后又重新插入树。',
    );
  }

  @override
  void deactivate() {
    super.deactivate();

    widget.logController.add(
      category: 'State',
      method: 'deactivate',
      detail: 'State 即将从 Widget 树中移除时调用。可能是临时移除，也可能走向 dispose。',
    );
  }

  @override
  void dispose() {
    widget.logController.add(
      category: 'State',
      method: 'dispose',
      detail: 'State 永久移除时调用（只会一次）。必须在此释放资源：取消订阅、dispose 控制器、removeObserver 等。',
    );

    _asyncTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
  }

  // ====== 应用生命周期（WidgetsBindingObserver）======

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    widget.logController.add(
      category: 'App',
      method: 'didChangeAppLifecycleState',
      detail: '应用生命周期变化：$state（需要真实切后台/回前台等系统操作才能触发）。',
    );
  }

  @override
  void didHaveMemoryPressure() {
    widget.logController.add(
      category: 'App',
      method: 'didHaveMemoryPressure',
      detail: '系统内存压力较大时回调（不一定容易复现）。可在此释放缓存、降低内存占用。',
    );
  }

  @override
  void didChangePlatformBrightness() {
    widget.logController.add(
      category: 'App',
      method: 'didChangePlatformBrightness',
      detail: '系统亮度模式变化（浅色/深色）时回调。',
    );
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    widget.logController.add(
      category: 'App',
      method: 'didChangeLocales',
      detail: '系统语言/地区变化：${locales ?? const <Locale>[]}',
    );
  }

  @override
  Widget build(BuildContext context) {
    _buildCount += 1;

    // 注意：build 中尽量不要做副作用。
    // 为了教学演示“build 被调用”，这里用 post frame 的方式记录日志。
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.logController.add(
        category: 'State',
        method: 'build',
        detail: 'build 第 $_buildCount 次执行：可能由 setState、父组件重建、依赖变化、MediaQuery/Theme 变化等触发。',
      );
    });

    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.only(bottom: 12),
      children: [
        Card(
          elevation: 0,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '演示组件状态快照',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text('来自父组件的 title：${widget.title}'),
                Text('本组件内部 counter：$_counter（用于触发 setState）'),
                Text('本组件 build 次数：$_buildCount'),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _counter += 1;
                        });

                        widget.logController.add(
                          category: 'State',
                          method: 'setState',
                          detail: '按钮触发 setState：counter=$_counter（下一帧会重新 build）。',
                        );
                      },
                      child: const Text('本组件 setState（counter+1）'),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        widget.logController.add(
                          category: 'State',
                          method: 'mounted',
                          detail: '当前 mounted=$mounted。mounted=false 时说明 State 已被移除，不应再 setState。',
                        );
                      },
                      child: const Text('输出 mounted 状态'),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        _asyncTimer?.cancel();

                        widget.logController.add(
                          category: 'State',
                          method: '异步示例',
                          detail: '2 秒后尝试 setState：演示为什么需要先判断 mounted。',
                        );

                        _asyncTimer = Timer(const Duration(seconds: 2), () {
                          if (!mounted) {
                            widget.logController.add(
                              category: 'State',
                              method: 'mounted',
                              detail: '异步回调触发时 mounted=false：已经离开页面/被销毁，因此跳过 setState。',
                            );
                            return;
                          }

                          setState(() {
                            _counter += 10;
                          });

                          widget.logController.add(
                            category: 'State',
                            method: 'setState',
                            detail: '异步回调成功 setState：counter=$_counter。',
                          );
                        });
                      },
                      child: const Text('异步 + mounted 示例'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Widget 生命周期（概念）',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        const WidgetLifecycleOverviewSection(),
        const SizedBox(height: 12),
        const KeyAndElementSection(),
        const SizedBox(height: 12),
        Text(
          'State 生命周期（重点）',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        const StateMountedSection(),
        const SizedBox(height: 12),
        const StateInitStateSection(),
        const SizedBox(height: 12),
        const StateDidChangeDependenciesSection(),
        const SizedBox(height: 12),
        const StateBuildSection(),
        const SizedBox(height: 12),
        const StateDidUpdateWidgetSection(),
        const SizedBox(height: 12),
        const StateSetStateSection(),
        const SizedBox(height: 12),
        const StateReassembleSection(),
        const SizedBox(height: 12),
        const StateDeactivateSection(),
        const SizedBox(height: 12),
        const StateDisposeSection(),
        const SizedBox(height: 12),
        Text(
          '应用生命周期（补充）',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        const AppLifecycleObserverSection(),
      ],
    );
  }
}
