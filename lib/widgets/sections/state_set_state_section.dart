import 'package:flutter/material.dart';

import '../lifecycle_section_card.dart';

/// setState：触发重建的核心机制。
class StateSetStateSection extends StatelessWidget {
  const StateSetStateSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const LifecycleSectionCard(
      title: 'setState：告诉框架“状态变了，需要重新 build”',
      summary:
          '`setState` 不会立刻重建，而是把“需要重建”的信息标记给框架，'
          '框架会在下一帧统一安排 build。\n\n'
          '你可以把 setState 理解为：\n'
          '“我改变了某些会影响 UI 的字段，请在合适的时机重新调用 build”。',
      whenCalled:
          '当你需要更新 UI 时调用。通常由：按钮点击、网络请求完成、定时器触发、动画回调等引起。',
      typicalUses: <String>[
        '更新计数器、列表数据、加载状态等。',
        '把异步结果写入状态：例如请求成功后更新 data。',
      ],
      commonPitfalls: <String>[
        '在 build 里调用 setState：可能导致循环 build。',
        '异步回调里不判断 mounted 就 setState：页面已销毁时会抛异常。',
        '在 setState 回调里做耗时计算：应该先算好，再 setState 更新结果。',
      ],
      relatedApis: <String>[
        'setState',
        'mounted',
        'Future/async',
      ],
      exampleCode: 'onPressed: () async {\n'
          '  setState(() => loading = true);\n'
          '  final result = await fetch();\n'
          '  if (!mounted) return;\n'
          '  setState(() {\n'
          '    loading = false;\n'
          '    data = result;\n'
          '  });\n'
          '}',
    );
  }
}
