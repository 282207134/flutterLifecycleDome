import 'package:flutter/material.dart';

/// 用于展示“某个生命周期点”的统一样式卡片。
///
/// 为了让学习成本更低，本项目把每个生命周期方法的说明拆成多个小组件，
/// 而这些小组件内部统一使用本卡片来排版。
class LifecycleSectionCard extends StatelessWidget {
  const LifecycleSectionCard({
    super.key,
    required this.title,
    required this.summary,
    this.whenCalled,
    this.typicalUses = const <String>[],
    this.commonPitfalls = const <String>[],
    this.relatedApis = const <String>[],
    this.exampleCode,
  });

  final String title;
  final String summary;

  /// 何时触发（可选）。
  final String? whenCalled;

  /// 典型用途（可选）。
  final List<String> typicalUses;

  /// 常见坑位（可选）。
  final List<String> commonPitfalls;

  /// 相关 API / 关键词（可选）。
  final List<String> relatedApis;

  /// 示例代码（可选，建议保持短小）。
  final String? exampleCode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceVariant,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(summary, style: theme.textTheme.bodyMedium),
            if (whenCalled != null) ...[
              const SizedBox(height: 10),
              _SubTitle(text: '何时调用'),
              const SizedBox(height: 4),
              Text(whenCalled!, style: theme.textTheme.bodyMedium),
            ],
            if (typicalUses.isNotEmpty) ...[
              const SizedBox(height: 10),
              _SubTitle(text: '典型用途'),
              const SizedBox(height: 4),
              _BulletList(items: typicalUses),
            ],
            if (commonPitfalls.isNotEmpty) ...[
              const SizedBox(height: 10),
              _SubTitle(text: '常见坑位 / 注意事项'),
              const SizedBox(height: 4),
              _BulletList(items: commonPitfalls),
            ],
            if (relatedApis.isNotEmpty) ...[
              const SizedBox(height: 10),
              _SubTitle(text: '相关 API / 关键词'),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final api in relatedApis)
                    Chip(
                      label: Text(api),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
            ],
            if (exampleCode != null) ...[
              const SizedBox(height: 10),
              _SubTitle(text: '示例代码'),
              const SizedBox(height: 6),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: SelectableText(
                    exampleCode!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      height: 1.35,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SubTitle extends StatelessWidget {
  const _SubTitle({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.labelLarge?.copyWith(
        color: theme.colorScheme.primary,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _BulletList extends StatelessWidget {
  const _BulletList({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('• ', style: theme.textTheme.bodyMedium),
                Expanded(child: Text(item, style: theme.textTheme.bodyMedium)),
              ],
            ),
          ),
      ],
    );
  }
}
