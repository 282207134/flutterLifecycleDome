import 'package:flutter/material.dart';

import '../lifecycle_section_card.dart';

/// build：最频繁执行的生命周期方法。
class StateBuildSection extends StatelessWidget {
  const StateBuildSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const LifecycleSectionCard(
      title: 'build：声明式 UI 的核心（会被频繁调用）',
      summary:
          'build 的职责是：根据“当前状态”返回一棵新的 Widget 树。\n\n'
          'build 可能因为很多原因被调用：\n'
          '- 本 State 调用 setState\n'
          '- 父组件重建\n'
          '- 依赖的 InheritedWidget 变化（Theme/MediaQuery 等）\n'
          '- 屏幕尺寸变化、文本缩放变化等（依赖场景）',
      whenCalled:
          '只要框架认为 UI 可能需要更新，就会安排一次 build。你应该假设 build 会被调用很多次。',
      typicalUses: <String>[
        '只做 UI 组装：把数据映射为 Widget。',
        '把复杂 UI 拆成小 Widget：提升可读性，也有利于局部重建。',
        '必要时使用 const、缓存、Selector 等降低 rebuild 成本（学习阶段先掌握原则）。',
      ],
      commonPitfalls: <String>[
        '在 build 中发起网络请求或执行耗时计算：会导致卡顿，甚至重复请求。',
        '在 build 中调用 setState：可能造成循环重建。',
      ],
      relatedApis: <String>[
        'build',
        'setState',
        'const',
        'InheritedWidget',
      ],
      exampleCode: '@override\n'
          'Widget build(BuildContext context) {\n'
          '  return Column(\n'
          '    children: [\n'
          '      Text(\'counter: \\$counter\'),\n'
          '      ElevatedButton(\n'
          '        onPressed: () => setState(() => counter++),\n'
          '        child: const Text(\'加一\'),\n'
          '      ),\n'
          '    ],\n'
          '  );\n'
          '}',
    );
  }
}
