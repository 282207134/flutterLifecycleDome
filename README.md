# Flutter 生命周期学习项目（中文注释与文档）

这个仓库用于以“生命周期驱动”的方式学习 Flutter。

## 目标

- 主程序（页面）以 **生命周期** 为主线组织代码：
  - `initState / didChangeDependencies / build / didUpdateWidget / deactivate / dispose`
  - 额外包含：`mounted`、`reassemble（热重载）`、以及应用层 `AppLifecycleState`
- 每个生命周期方法对应的“讲解内容”放在独立组件中，便于阅读与维护。
- **注释与文档全部使用中文**，并尽可能详细。

## 目录结构

- `lib/main.dart`：入口
- `lib/lifecycle_demo_app.dart`：App 根组件（提供主题切换，方便触发依赖变化）
- `lib/pages/lifecycle_demo_shell_page.dart`：父组件（通过按钮触发：更新参数、切换 Key、显示/隐藏子树等）
- `lib/pages/lifecycle_demo_body.dart`：核心演示组件（重写生命周期方法并记录日志）
- `lib/widgets/sections/*`：每个生命周期方法的中文讲解组件
- `lib/widgets/log/*`：生命周期日志面板
- `docs/Flutter生命周期详解.md`：更完整的生命周期说明（中文）

## 如何运行

```bash
flutter pub get
flutter run
```

打开后可以通过页面顶部按钮触发不同生命周期：

- “父组件更新参数” → 触发子组件 `didUpdateWidget`
- “切换 Key” → 触发子组件 **State 重建**（旧的 `dispose` + 新的 `initState`）
- “切换主题” → 触发 `didChangeDependencies`（因为 `Theme` 属于 `InheritedWidget`）
- “显示/隐藏演示组件” → 触发 `deactivate / dispose`

> 注意：应用进入后台/前台触发的 `AppLifecycleState` 需要通过真实的系统操作（home 键、切后台等）才能看到。
