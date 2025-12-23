import 'package:flutter/material.dart';

import '../lifecycle_section_card.dart';

/// didChangeDependencies：依赖变化时的回调。
class StateDidChangeDependenciesSection extends StatelessWidget {
  const StateDidChangeDependenciesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const LifecycleSectionCard(
      title: 'didChangeDependencies：InheritedWidget 变化时触发',
      summary:
          '`didChangeDependencies` 会在两类场景触发：\n'
          '1) 首次：紧跟在 initState 之后、第一次 build 之前\n'
          '2) 后续：当你依赖的 InheritedWidget 发生变化（如 Theme/MediaQuery/Localizations）\n\n'
          '如果你的初始化逻辑需要依赖 context（并且读取了 InheritedWidget），这是最合适的位置。',
      whenCalled:
          '示例项目中点击“切换主题”，会导致 Theme 变化，从而触发 didChangeDependencies。',
      typicalUses: <String>[
        '读取 Theme.of(context)、MediaQuery.of(context) 并据此初始化某些状态。',
        '依赖本地化/语言变化重新计算文本。',
      ],
      commonPitfalls: <String>[
        '把“只想执行一次”的逻辑写在 didChangeDependencies 却忘了加标记：会导致多次执行。',
        '在 didChangeDependencies 里频繁 setState：可能造成额外的 build。',
      ],
      relatedApis: <String>[
        'didChangeDependencies',
        'InheritedWidget',
        'Theme.of',
        'MediaQuery.of',
      ],
      exampleCode: 'bool _inited = false;\n\n'
          '@override\n'
          'void didChangeDependencies() {\n'
          '  super.didChangeDependencies();\n'
          '  if (_inited) return;\n'
          '  _inited = true;\n'
          '  final color = Theme.of(context).colorScheme.primary;\n'
          '  // 基于依赖做初始化\n'
          '}',
    );
  }
}
