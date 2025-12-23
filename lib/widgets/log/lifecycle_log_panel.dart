import 'package:flutter/material.dart';

import '../../controllers/lifecycle_log_controller.dart';

/// 生命周期日志面板。
///
/// - 通过 `ValueListenableBuilder` 监听日志变化
/// - 只负责展示，不负责写入
class LifecycleLogPanel extends StatelessWidget {
  const LifecycleLogPanel({
    super.key,
    required this.controller,
    this.title = '生命周期日志（最新在上）',
  });

  final LifecycleLogController controller;
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: controller.logs,
                builder: (context, logs, _) {
                  if (logs.isEmpty) {
                    return const Center(
                      child: Text('暂无日志：请点击上方按钮或操作应用触发生命周期。'),
                    );
                  }

                  return ListView.separated(
                    itemCount: logs.length,
                    separatorBuilder: (_, __) => const Divider(height: 12),
                    itemBuilder: (context, index) {
                      final log = logs[index];
                      return Text(
                        '[${log.formattedTime}] ${log.category}.${log.method}\n${log.detail}',
                        style: theme.textTheme.bodySmall?.copyWith(height: 1.25),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
