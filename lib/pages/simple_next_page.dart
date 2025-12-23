import 'package:flutter/material.dart';

/// 一个简单的第二页：用于演示路由切换。
///
/// 重点提示：
/// - `Navigator.push` 通常不会让前一个页面的 State 被销毁
/// - 只有当页面从导航栈移除，或者对应 Widget 从树上移除时，才会走到 `dispose`
class SimpleNextPage extends StatelessWidget {
  const SimpleNextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('新页面')),
      body: const Center(
        child: Text(
          '这是一个新页面。\n\n'
          '返回上一页后，你可以继续观察：\n'
          '- 子组件是否会 dispose？\n'
          '- 日志是否有新的生命周期记录？',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
