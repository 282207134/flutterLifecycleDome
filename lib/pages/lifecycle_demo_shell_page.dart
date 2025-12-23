import 'package:flutter/material.dart';

import '../controllers/lifecycle_log_controller.dart';
import '../widgets/log/lifecycle_log_panel.dart';
import 'lifecycle_demo_body.dart';
import 'simple_next_page.dart';

/// 父组件（外壳页）：
///
/// 这里的按钮用于触发子组件的各种生命周期：
///
/// - 父组件更新参数 → 子组件 `didUpdateWidget`
/// - 切换 Key → 子组件 State 重建（旧 `dispose` + 新 `initState`）
/// - 切换主题（InheritedWidget 变化）→ 子组件 `didChangeDependencies`
/// - 显示/隐藏子树 → 子组件 `deactivate / dispose`
class LifecycleDemoShellPage extends StatefulWidget {
  const LifecycleDemoShellPage({
    super.key,
    required this.logController,
    required this.onToggleThemeSeed,
    required this.themeSeedLabel,
  });

  final LifecycleLogController logController;
  final VoidCallback onToggleThemeSeed;
  final String themeSeedLabel;

  @override
  State<LifecycleDemoShellPage> createState() => _LifecycleDemoShellPageState();
}

class _LifecycleDemoShellPageState extends State<LifecycleDemoShellPage> {
  int _configVersion = 1;
  bool _useUniqueKey = false;
  bool _showDemo = true;

  void _updateChildConfig() {
    setState(() {
      _configVersion += 1;
    });

    widget.logController.add(
      category: '父组件',
      method: 'setState',
      detail: '父组件触发重建：configVersion=$_configVersion（子组件可能进入 didUpdateWidget）',
    );
  }

  void _toggleKey() {
    setState(() {
      _useUniqueKey = !_useUniqueKey;
    });

    widget.logController.add(
      category: '父组件',
      method: 'setState',
      detail: _useUniqueKey
          ? '已切换为“变化的 Key”：子组件的 State 将更容易被销毁并重建。'
          : '已切换为“稳定的 Key”：子组件的 State 更容易被复用。',
    );
  }

  void _toggleDemoVisibility() {
    setState(() {
      _showDemo = !_showDemo;
    });

    widget.logController.add(
      category: '父组件',
      method: 'setState',
      detail: _showDemo
          ? '重新把子组件插入树中：将触发 initState / didChangeDependencies / build。'
          : '从树上移除子组件：通常会触发 deactivate / dispose。',
    );
  }

  void _clearLogs() {
    widget.logController.clear();
    widget.logController.add(
      category: '父组件',
      method: 'clear',
      detail: '已清空日志。',
    );
  }

  void _openNextPage() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const SimpleNextPage(),
      ),
    );

    widget.logController.add(
      category: '父组件',
      method: 'Navigator.push',
      detail: '打开了一个新页面。注意：仅“压栈”通常不会导致当前页面的 State dispose。',
    );
  }

  @override
  Widget build(BuildContext context) {
    final childKey = _useUniqueKey ? ValueKey(_configVersion) : const ValueKey('stable-child');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter 生命周期学习（中文）'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '控制区：通过这些按钮“制造条件”，观察子组件生命周期。\n'
                    '当前主题种子色：${widget.themeSeedLabel}；configVersion=$_configVersion；'
                    'Key=${_useUniqueKey ? '变化' : '稳定'}；子组件=${_showDemo ? '显示' : '隐藏'}',
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      ElevatedButton(
                        onPressed: _updateChildConfig,
                        child: const Text('父组件更新参数'),
                      ),
                      ElevatedButton(
                        onPressed: _toggleKey,
                        child: const Text('切换 Key（影响 State 复用）'),
                      ),
                      ElevatedButton(
                        onPressed: widget.onToggleThemeSeed,
                        child: const Text('切换主题（触发依赖变化）'),
                      ),
                      ElevatedButton(
                        onPressed: _toggleDemoVisibility,
                        child: Text(_showDemo ? '隐藏演示组件' : '显示演示组件'),
                      ),
                      OutlinedButton(
                        onPressed: _openNextPage,
                        child: const Text('打开新页面'),
                      ),
                      OutlinedButton(
                        onPressed: _clearLogs,
                        child: const Text('清空日志'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Expanded(
                      child: _showDemo
                          ? LifecycleDemoBody(
                              key: childKey,
                              title: '子组件配置版本：$_configVersion',
                              logController: widget.logController,
                            )
                          : const Center(
                              child: Text(
                                '子组件已从树上移除。\n'
                                '再次点击“显示演示组件”，可以观察新 State 的创建。',
                                textAlign: TextAlign.center,
                              ),
                            ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 260,
                      child: LifecycleLogPanel(controller: widget.logController),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
