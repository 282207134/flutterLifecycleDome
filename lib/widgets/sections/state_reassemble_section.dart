import 'package:flutter/material.dart';

import '../lifecycle_section_card.dart';

/// reassemble：热重载相关生命周期。
class StateReassembleSection extends StatelessWidget {
  const StateReassembleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const LifecycleSectionCard(
      title: 'reassemble：热重载（Hot Reload）时触发',
      summary:
          '当你在开发模式下进行热重载时，框架会调用 reassemble。\n\n'
          '它不是线上用户会遇到的生命周期，但对调试很有价值。',
      whenCalled:
          '仅在 debug 模式下热重载触发。release/profile 模式下通常不会触发。',
      typicalUses: <String>[
        '开发调试时重置某些临时状态。',
        '在调试阶段重新加载 mock 数据。',
      ],
      commonPitfalls: <String>[
        '把线上必须执行的逻辑放在 reassemble：上线后不会跑。',
      ],
      relatedApis: <String>[
        'reassemble',
        'Hot Reload',
      ],
    );
  }
}
