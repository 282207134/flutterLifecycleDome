import 'package:flutter/material.dart';

import '../lifecycle_section_card.dart';

/// 应用生命周期（AppLifecycleState）与 WidgetsBindingObserver 说明。
class AppLifecycleObserverSection extends StatelessWidget {
  const AppLifecycleObserverSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const LifecycleSectionCard(
      title: '应用生命周期：WidgetsBindingObserver + AppLifecycleState',
      summary:
          '除了 Widget/State 的生命周期之外，Flutter 还提供“应用级生命周期”。\n\n'
          '典型场景：应用切后台/回前台、来电话导致 inactive、系统回收内存等。\n\n'
          '在示例项目中，演示组件实现了 WidgetsBindingObserver，并在 initState 中 addObserver、dispose 中 removeObserver。',
      whenCalled:
          '只有当你真正把应用切到后台、再切回前台等系统操作时，才会触发 didChangeAppLifecycleState。',
      typicalUses: <String>[
        '回到前台时刷新数据（resumed）。',
        '进入后台时暂停动画/停止定位/停止音视频（paused）。',
        '收到内存压力回调时清理缓存（didHaveMemoryPressure）。',
      ],
      commonPitfalls: <String>[
        '只 addObserver 不 removeObserver：容易造成回调继续触发，甚至引发内存泄漏。',
        '把“页面生命周期”和“应用生命周期”混淆：二者是不同维度。',
      ],
      relatedApis: <String>[
        'WidgetsBindingObserver',
        'didChangeAppLifecycleState',
        'AppLifecycleState.resumed/paused',
        'didHaveMemoryPressure',
      ],
      exampleCode: 'class _State extends State<MyWidget> with WidgetsBindingObserver {\n'
          '  @override\n'
          '  void initState() {\n'
          '    super.initState();\n'
          '    WidgetsBinding.instance.addObserver(this);\n'
          '  }\n\n'
          '  @override\n'
          '  void didChangeAppLifecycleState(AppLifecycleState state) {\n'
          '    // 处理前后台切换\n'
          '  }\n\n'
          '  @override\n'
          '  void dispose() {\n'
          '    WidgetsBinding.instance.removeObserver(this);\n'
          '    super.dispose();\n'
          '  }\n'
          '}',
    );
  }
}
