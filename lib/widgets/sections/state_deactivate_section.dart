import 'package:flutter/material.dart';

import '../lifecycle_section_card.dart';

/// deactivate：从树上移除前的阶段。
class StateDeactivateSection extends StatelessWidget {
  const StateDeactivateSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const LifecycleSectionCard(
      title: 'deactivate：State 即将从树上移除',
      summary:
          '当 State 从 Widget 树中被移除时会调用 deactivate。\n\n'
          '它可能意味着“临时移除”（稍后又会 activate），也可能意味着即将 dispose。\n'
          '在业务开发中，你可以把它理解为“销毁前的一个阶段”。',
      whenCalled:
          '示例项目中点击“隐藏演示组件”会把子树移除，通常会触发 deactivate，然后进入 dispose。',
      typicalUses: <String>[
        '很少需要在这里写业务逻辑。更多时候把资源释放放在 dispose。',
      ],
      commonPitfalls: <String>[
        '在 deactivate 里释放资源但忘了考虑“可能会重新插入树”的情况。',
      ],
      relatedApis: <String>[
        'deactivate',
        'activate',
        'dispose',
      ],
    );
  }
}
