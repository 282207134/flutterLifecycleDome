import 'package:flutter/material.dart';

import '../lifecycle_section_card.dart';

/// Key 与 Element 的关系说明。
class KeyAndElementSection extends StatelessWidget {
  const KeyAndElementSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const LifecycleSectionCard(
      title: 'Key 与 Element：决定“能不能复用 State”',
      summary:
          '当父组件 rebuild 时，框架会尝试把“新 Widget”更新到“旧 Element”上。\n'
          '能否更新，取决于两个核心条件：\n'
          '1) Widget 的 runtimeType 是否相同（同一个组件类型）\n'
          '2) Key 是否相同（或都为 null，并且位置匹配）\n\n'
          '一旦框架认为“不能更新”，就会销毁旧的 Element/State，创建新的 Element/State。',
      whenCalled:
          '当你在父组件里切换 Key（例如从稳定 Key 切换到 ValueKey(版本号)）时，通常会看到子组件：dispose → initState 的完整过程。',
      typicalUses: <String>[
        '列表项使用 ValueKey(id)：让列表 reorder/插入/删除时，状态能跟随正确的业务数据。',
        '使用 GlobalKey 获取 State：例如表单校验、访问子组件方法（注意谨慎使用）。',
      ],
      commonPitfalls: <String>[
        '在列表里不用 Key 或用 index 当 Key：当数据顺序变化时，很容易导致状态错位。',
        '滥用 GlobalKey：会增加框架工作量，也可能破坏局部更新的优势。',
      ],
      relatedApis: <String>[
        'Key',
        'ValueKey',
        'UniqueKey',
        'GlobalKey',
        'Element.update',
      ],
      exampleCode: 'ListView.builder(\n'
          '  itemCount: items.length,\n'
          '  itemBuilder: (context, index) {\n'
          '    final item = items[index];\n'
          '    return ListTile(\n'
          '      key: ValueKey(item.id),\n'
          '      title: Text(item.title),\n'
          '    );\n'
          '  },\n'
          ')',
    );
  }
}
