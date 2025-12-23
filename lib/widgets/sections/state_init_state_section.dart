import 'package:flutter/material.dart';

import '../lifecycle_section_card.dart';

/// initState：首次插入树时的初始化入口。
class StateInitStateSection extends StatelessWidget {
  const StateInitStateSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const LifecycleSectionCard(
      title: 'initState：只调用一次的初始化阶段',
      summary:
          '当 State 第一次被插入 Widget 树时调用。只会调用一次。\n\n'
          '这是做“一次性初始化”的最佳位置：例如创建控制器、订阅流、注册监听、初始化变量等。',
      whenCalled:
          '调用顺序通常是：createState → initState → didChangeDependencies → build。',
      typicalUses: <String>[
        '创建并初始化 AnimationController / TabController / ScrollController。',
        '订阅 Stream、EventBus、通知，并在 dispose 里取消。',
        'WidgetsBinding.instance.addObserver(this) 监听应用生命周期。',
        '发起一次性请求（必要时结合 mounted 与取消逻辑）。',
      ],
      commonPitfalls: <String>[
        '忘记调用 super.initState()。',
        '在 initState 中依赖 InheritedWidget（如 Theme.of(context)）做初始化：通常应放到 didChangeDependencies。',
        '在 initState 里做太重的同步计算：会阻塞首帧渲染。',
      ],
      relatedApis: <String>[
        'initState',
        'WidgetsBindingObserver',
        'addObserver/removeObserver',
        'AnimationController',
      ],
      exampleCode: '@override\n'
          'void initState() {\n'
          '  super.initState();\n'
          '  controller = AnimationController(vsync: this);\n'
          '  WidgetsBinding.instance.addObserver(this);\n'
          '}',
    );
  }
}
