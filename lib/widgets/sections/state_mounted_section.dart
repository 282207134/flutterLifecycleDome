import 'package:flutter/material.dart';

import '../lifecycle_section_card.dart';

/// mounted：判断当前 State 是否仍在 Widget 树中。
class StateMountedSection extends StatelessWidget {
  const StateMountedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const LifecycleSectionCard(
      title: 'mounted：避免“已销毁后还 setState”',
      summary:
          '`mounted` 是 `State` 的一个 bool 属性，用来表示该 State 是否仍然挂载在 Widget 树上。\n\n'
          '只要 State 走到 `dispose`，mounted 就会变成 false。此时如果还调用 setState，会抛异常。',
      whenCalled:
          'mounted 不是回调方法，而是“随时可读”的状态。常见于异步回调（网络请求/定时器/动画回调）中。',
      typicalUses: <String>[
        '异步回调里调用 setState 前先判断 mounted。',
        '在 dispose 里取消 Timer、StreamSubscription，避免回调继续触发。',
      ],
      commonPitfalls: <String>[
        'Future 完成后直接 setState：如果页面已被 pop，可能导致 setState called after dispose。',
      ],
      relatedApis: <String>[
        'mounted',
        'dispose',
        'Timer.cancel',
        'StreamSubscription.cancel',
      ],
      exampleCode: 'Future<void> load() async {\n'
          '  final result = await fetch();\n'
          '  if (!mounted) return;\n'
          '  setState(() {\n'
          '    data = result;\n'
          '  });\n'
          '}',
    );
  }
}
