# Flutter 生命周期详解（Widget / State / App）

本文档用于配合示例代码理解 Flutter 生命周期。

> 说明：Flutter 中更精确的说法是：**Widget 是不可变的配置**，真正“活着”的是 `Element` 与 `State`。
> 但是对日常开发而言，理解 Widget/State 的生命周期已经能解决绝大多数问题。

---

## 1. Widget 生命周期：不可变配置 + 重建

### 1.1 Widget 的核心特性

- **不可变（immutable）**：Widget 一旦创建，它的字段值就不应该再改变。
- 当父组件重建导致配置变化时，框架通常会：
  1. 创建一个新的 Widget 实例（新配置）
  2. 尝试复用旧的 `Element/State`（前提：类型相同，且 `key` 满足可更新条件）

### 1.2 Widget 重建的常见触发条件

- 父组件调用 `setState` 导致重建
- 父组件传入的参数发生变化（例如 `title`）
- `key` 发生变化（会影响 State 是否复用）
- 依赖的 `InheritedWidget` 发生变化（例如 `Theme`、`MediaQuery`、`Localizations`）

### 1.3 Key 的作用（非常重要）

- **相同的 Key**：框架更容易“认出这是同一个位置的同一个 Widget”，从而复用 `Element/State`。
- **不同的 Key**：会让框架认为这是一个“全新的 Widget”，旧的 State 可能会被销毁，新 State 被创建。

在示例项目中，可以通过“切换 Key”按钮观察：

- 旧 State：`deactivate → dispose`
- 新 State：`initState → didChangeDependencies → build`

---

## 2. State 生命周期（StatefulWidget）：真正管理状态的地方

### 2.1 典型调用顺序（首次插入 Widget 树）

```
createState()
  → initState()
  → didChangeDependencies()
  → build()
```

### 2.2 父组件更新配置（参数变化）

```
didUpdateWidget(oldWidget)
  → build()
```

### 2.3 从树上移除（永久销毁）

```
deactivate()
  → dispose()
```

> `deactivate` 有时也会出现在“临时移除/移动位置”的场景中；但在多数业务代码里，你可以把它理解为销毁前的一个阶段。

---

## 3. 生命周期方法逐个说明（更偏实战）

### 3.1 mounted

- `mounted` 表示当前 `State` 是否还挂载在 Widget 树上。
- 当你在异步回调中准备调用 `setState` 时，应该优先判断：

```dart
if (!mounted) return;
setState(() {});
```

### 3.2 initState

- 只会调用一次：**首次插入 Widget 树**时。
- 典型用途：
  - 初始化一次性对象（`AnimationController`、`ScrollController` 等）
  - 发起一次性请求、注册监听（注意在 `dispose` 里取消）
  - `WidgetsBinding.instance.addObserver(this)`（监听应用生命周期）

### 3.3 didChangeDependencies

- 首次会在 `initState` 之后调用。
- 当依赖的 `InheritedWidget` 变化时会再次调用，例如：
  - `Theme.of(context)`
  - `MediaQuery.of(context)`
  - `Localizations.of(context)`
- 典型用途：
  - 需要用到 `context` 并依赖 InheritedWidget 的初始化逻辑

### 3.4 build

- 这是最频繁执行的方法。
- 原则：
  - **保持纯粹**：尽量只做 UI 组装
  - 避免耗时与副作用（网络请求、写文件、复杂计算）

### 3.5 didUpdateWidget

- 当父组件重建并传入了新的 Widget 配置时调用。
- 常见写法：对比新旧参数并做增量处理：

```dart
@override
void didUpdateWidget(covariant MyWidget oldWidget) {
  super.didUpdateWidget(oldWidget);
  if (widget.id != oldWidget.id) {
    // 例如：重新请求数据
  }
}
```

### 3.6 setState

- `setState` 的作用：告诉框架“我的状态变化了，请在下一帧重新 build”。
- 注意：
  - 不要在 `build` 里调用 `setState`
  - 不要把大对象的计算放在 `setState` 回调里（应该先算好，再 setState 更新结果）

### 3.7 reassemble（热重载）

- 开发模式下热重载会触发。
- 可用来：
  - 重置一些调试状态
  - 重新加载 mock 数据

### 3.8 deactivate / dispose

- `deactivate`：从树上移除时会调用（可能是临时的，也可能是永久销毁）。
- `dispose`：永久销毁前调用，**只会调用一次**。
- `dispose` 必做：
  - 取消订阅（`StreamSubscription.cancel()`）
  - `controller.dispose()`
  - `WidgetsBinding.instance.removeObserver(this)`

---

## 4. 应用生命周期（AppLifecycleState）

当应用进入后台/前台、屏幕锁定等，会触发：

- `AppLifecycleState.resumed`：回到前台
- `AppLifecycleState.inactive`：非活动（例如来电话、控制中心）
- `AppLifecycleState.paused`：进入后台
- `AppLifecycleState.detached`：View 分离（较少见）

实现方式（示例代码中已包含）：

```dart
class _State extends State<MyWidget> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // 处理状态变化
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
```

---

## 5. 建议的学习方式

1. 先运行项目，点击按钮触发不同生命周期。
2. 对照日志面板观察调用顺序。
3. 再打开 `lib/widgets/sections/` 阅读每个生命周期方法的中文讲解组件。

