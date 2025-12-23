import 'package:flutter/material.dart';

import '../lifecycle_section_card.dart';

/// Widget 生命周期概览。
///
/// 重点结论：
/// - Widget 本身是“配置”（不可变）
/// - 真正被框架复用/更新的是 `Element`，以及（若存在）对应的 `State`
class WidgetLifecycleOverviewSection extends StatelessWidget {
  const WidgetLifecycleOverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const LifecycleSectionCard(
      title: 'Widget：不可变（immutable）的配置对象',
      summary:
          'Widget 一旦创建就不应该被修改。当父组件重建或配置变化时，框架通常会创建新的 Widget 实例，并尝试复用旧的 Element/State。\n\n'
          '因此，理解“Widget 会被频繁重建”是 Flutter 的基本思维方式：你写的是声明式 UI（描述此刻应该长什么样），而不是命令式 UI（一步步去改 View）。',
      whenCalled:
          'Widget 没有像 State 那样的 initState/dispose 方法。它的“生命周期”更多体现在：何时创建新的实例、何时复用旧的 Element/State、以及 Key 如何影响更新策略。',
      typicalUses: <String>[
        '使用 const 构造函数：让框架在可能的情况下复用对象，减少不必要的 rebuild 成本。',
        '合理使用 Key：在列表/动态子树中保持元素身份，避免状态错位。',
        '把可变数据放在 State / 状态管理中，而不是 Widget 字段里。',
      ],
      commonPitfalls: <String>[
        '误以为“Widget 会一直存在”：实际上 Widget 可能在每次 build 都是新对象。',
        '在 Widget 字段里保存可变对象并修改它：这会让数据流难以追踪。',
      ],
      relatedApis: <String>[
        'const 构造函数',
        'Key / ValueKey / UniqueKey',
        'Element',
        'StatelessWidget / StatefulWidget',
      ],
      exampleCode: 'class TitleText extends StatelessWidget {\n'
          '  const TitleText(this.title, {super.key});\n\n'
          '  final String title;\n\n'
          '  @override\n'
          '  Widget build(BuildContext context) {\n'
          '    return Text(title);\n'
          '  }\n'
          '}',
    );
  }
}
