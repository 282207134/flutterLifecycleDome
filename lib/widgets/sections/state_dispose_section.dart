import 'package:flutter/material.dart';

import '../lifecycle_section_card.dart';

/// dispose：释放资源，避免内存泄漏。
class StateDisposeSection extends StatelessWidget {
  const StateDisposeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const LifecycleSectionCard(
      title: 'dispose：永久销毁前释放资源（必须重视）',
      summary:
          'dispose 会在 State 永久从树上移除时调用（只会一次）。\n\n'
          '这是释放资源的最后机会：如果忘记取消订阅或 dispose 控制器，容易造成内存泄漏、回调异常等。',
      whenCalled:
          '当页面被 pop、或者某个 Widget 子树被父组件移除时，相关 State 会走到 dispose。',
      typicalUses: <String>[
        '取消 StreamSubscription / Timer。',
        '调用 AnimationController/ScrollController/TextEditingController.dispose()。',
        'WidgetsBinding.instance.removeObserver(this)。',
      ],
      commonPitfalls: <String>[
        '忘记调用 super.dispose()。',
        '只创建控制器不释放：长期使用会导致内存增长。',
      ],
      relatedApis: <String>[
        'dispose',
        'StreamSubscription.cancel',
        'Timer.cancel',
        'Controller.dispose',
      ],
      exampleCode: '@override\n'
          'void dispose() {\n'
          '  sub?.cancel();\n'
          '  controller.dispose();\n'
          '  WidgetsBinding.instance.removeObserver(this);\n'
          '  super.dispose();\n'
          '}',
    );
  }
}
