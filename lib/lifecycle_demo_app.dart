import 'package:flutter/material.dart';

import 'controllers/lifecycle_log_controller.dart';
import 'pages/lifecycle_demo_shell_page.dart';

/// 应用根组件：
///
/// - 负责提供 `Theme`（用于演示 `didChangeDependencies` 的触发）
/// - 负责创建并持有日志控制器（跨组件/跨 State 复用，便于观察 Key 导致的重建）
class LifecycleDemoApp extends StatefulWidget {
  const LifecycleDemoApp({super.key});

  @override
  State<LifecycleDemoApp> createState() => _LifecycleDemoAppState();
}

class _LifecycleDemoAppState extends State<LifecycleDemoApp> {
  final LifecycleLogController _logController = LifecycleLogController();

  bool _useBlueSeed = true;

  @override
  void dispose() {
    _logController.dispose();
    super.dispose();
  }

  void _toggleThemeSeed() {
    setState(() {
      _useBlueSeed = !_useBlueSeed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _useBlueSeed ? Colors.blue : Colors.deepOrange,
      brightness: Brightness.light,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter 生命周期学习（中文）',
      theme: theme,
      home: LifecycleDemoShellPage(
        logController: _logController,
        onToggleThemeSeed: _toggleThemeSeed,
        themeSeedLabel: _useBlueSeed ? '蓝色' : '橙色',
      ),
    );
  }
}
