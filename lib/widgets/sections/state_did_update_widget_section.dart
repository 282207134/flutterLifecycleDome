import 'package:flutter/material.dart';

import '../lifecycle_section_card.dart';

/// didUpdateWidget：父组件重建导致配置变化时回调。
class StateDidUpdateWidgetSection extends StatelessWidget {
  const StateDidUpdateWidgetSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const LifecycleSectionCard(
      title: 'didUpdateWidget：对比新旧配置，做增量更新',
      summary:
          '当父组件重建，传入了新的 Widget 配置（例如参数变化）时调用。\n\n'
          '这一步非常适合做“增量更新”：只在关键参数变化时更新数据/重新订阅等。',
      whenCalled:
          '示例项目中点击“父组件更新参数”，会改变子组件的 title，从而触发 didUpdateWidget。',
      typicalUses: <String>[
        '对比新旧参数：如果 id 变了就重新请求数据。',
        '当回调函数/控制器等外部依赖变化时，重新绑定监听。',
      ],
      commonPitfalls: <String>[
        '忘记调用 super.didUpdateWidget(oldWidget)。',
        '不做对比直接重置所有状态：会引入不必要的重建和闪烁。',
      ],
      relatedApis: <String>[
        'didUpdateWidget',
        'oldWidget',
        'Key（影响是否复用 State）',
      ],
      exampleCode: '@override\n'
          'void didUpdateWidget(covariant MyWidget oldWidget) {\n'
          '  super.didUpdateWidget(oldWidget);\n'
          '  if (widget.userId != oldWidget.userId) {\n'
          '    // userId 变化：重新加载\n'
          '    _loadUser();\n'
          '  }\n'
          '}',
    );
  }
}
