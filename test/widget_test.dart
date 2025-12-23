import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_lifecycle_components_zh/lifecycle_demo_app.dart';

void main() {
  testWidgets('应用能够渲染主页面并显示控制区', (tester) async {
    await tester.pumpWidget(const LifecycleDemoApp());
    await tester.pumpAndSettle();

    expect(find.text('Flutter 生命周期学习（中文）'), findsOneWidget);
    expect(find.textContaining('控制区'), findsOneWidget);
    expect(find.textContaining('生命周期日志'), findsOneWidget);
  });
}
