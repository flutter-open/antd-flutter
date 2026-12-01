# 16 · Web 分包

> 第四轮·发布 | 前置：06,09-15

---

## 目标

Web 端使用 deferred import 实现路由级懒加载，减小首屏体积，提升加载速度。

> 关键约束：`deferred` 导入的必须是**页面 library**（业务文件），不是 Flutter SDK；并且 `builder` 是同步的，**不能在库加载完成前构造页面 Widget**。go_router 没有「原生 deferred builder」，必须配合 `loadLibrary()` + `FutureBuilder`/自定义 `DeferredWidget`。

---

## 执行步骤

### 1. 路由级 deferred import

`lib/core/router/app_router.dart`：

```dart
// 正确：deferred 的是业务页面库，路径相对本文件
import '../../features/home/home_page.dart' deferred as home_page;
import '../../features/components/overview/components_overview_page.dart'
    deferred as components_page;
import '../../features/components/demos/component_demo_page.dart'
    deferred as component_demo_page;
import '../../features/theme_editor/theme_editor_page.dart'
    deferred as theme_editor_page;
import '../../features/design/design_page.dart' deferred as design_page;
import '../../features/issue/issue_page.dart' deferred as issue_page;
import '../../features/settings/settings_page.dart' deferred as settings_page;
```

> 以上覆盖全部一级页面；`/components/:id` 与 `/components/:id/:demo` 共用 `component_demo_page` 库，不必重复声明。

```dart
GoRoute(
  path: AntdRoutes.components,
  pageBuilder: (context, state) => CustomTransitionPage(
    key: state.pageKey,
    child: DeferredPage(
      load: components_page.loadLibrary,
      builder: () => const components_page.ComponentsOverviewPage(),
    ),
  ),
)
```

> - **不要**写 `import 'package:flutter/widgets.dart' deferred as ...`：那只是 SDK 库，页面类根本不在里面
> - **不要**在 `builder:` 里直接 `const components_page.ComponentsOverviewPage()`：库未加载时该类不可用
> - `DeferredPage` 保证只在加载完成后才调用 `builder`

### 2. 通用 DeferredWidget（加载占位 + 错误态）

`lib/shared/widgets/deferred_page.dart`：

```dart
/// 页面级延迟加载壳：加载中显示占位，加载失败可重试
class DeferredPage extends StatefulWidget {
  const DeferredPage({super.key, required this.load, required this.builder});

  final Future<void> Function() load;
  final Widget Function() builder;

  @override
  State<DeferredPage> createState() => _DeferredPageState();
}

class _DeferredPageState extends State<DeferredPage> {
  late Future<void> _future = widget.load();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const LoadingPlaceholder();
        }
        if (snapshot.hasError) {
          return ErrorPlaceholder(
            message: '页面加载失败',
            onRetry: () => setState(() => _future = widget.load()),
          );
        }
        return widget.builder();   // 只有加载完成后才构造页面
      },
    );
  }
}
```

> 这里的 `FutureBuilder` 只用于等待 **deferred 模块加载**（`loadLibrary()`），不是业务接口状态，不违反 00 优先规则 9；业务异步仍走 AsyncNotifier + AsyncValue。

- `LoadingPlaceholder` / `ErrorPlaceholder` 是本项目 `lib/shared/widgets/` 内的薄封装，内部直接用库里的 `AntSpin` / `AntErrorBlock`，不要自己画一套
- `loadLibrary()` 返回同一 Future，重复调用不会重复下载
- 失败态必须显式处理，否则 `FutureBuilder` 会把错误页面渲染成空白
- 若希望所有 deferred 路由统一写法，可把 `pageBuilder` 抽成 `deferredPage(load, builder)` 工具函数

### 3. 每个功能模块独立文件

确保 `features/` 下每个页面是独立 library，可被 deferred 引用：

```
features/home/home_page.dart          → HomePage library
features/components/overview/...      → ComponentsOverviewPage library
features/components/demos/...          → ComponentDemoPage library
features/theme_editor/...             → ThemeEditorPage library
...
```

> `/components/:id` 与 `/components/:id/:demo`（Demo 级深链接）共用 ComponentDemoPage library，同一 deferred 分包，无需额外配置。

### 4. 首屏仅加载

- AppShell（导航壳）
- 首页 HomePage
- 主题/语言基础设施

其余页面按需加载。

> 注意：`app_router.dart` 自身会 import 各页面库的 deferred 声明，不会把页面代码打进首屏；但页面库之间不要互相 import 具体 Widget，否则会被静态依赖拉回主包。

### 5. 构建验证

```bash
flutter build web --wasm
```

- Flutter 3.50 已移除 HTML renderer 与 `--web-renderer` 选项，**不要**再写 `--web-renderer html`
- `--wasm` 下 deferred import 由 dart2wasm 支持；若某版本构建报错，可去掉 `--wasm` 退回默认 JS 构建验证分包
- 检查 `build/web/` 中是否生成多个分包文件：**JS 构建**为 `main.dart.js_*.part.js`；**wasm 构建（Flutter 3.50 实测）**只产出单个 `main.dart.wasm`，不会拆分 `*.part.wasm`。因此分包验收以 JS 构建为准，wasm 只验证可启动

---

## 验证清单

- [ ] Web 首屏仅加载核心代码，功能页按需加载
- [ ] JS 构建 `build/web/` 存在多个 `main.dart.js_*.part.js` deferred 分包（wasm 构建为单模块，不能作为拆分依据）
- [ ] 首页打开速度明显优于全量加载
- [ ] 各页面首次打开有 Loading 占位，无白屏
- [ ] 加载失败显示错误占位且可重试
- [ ] 代码中 deferred 导入的是页面 library，无 SDK 误导入

---

## 产出

- 路由级 deferred import 配置
- `lib/shared/widgets/deferred_page.dart`（加载占位 + 错误重试）
- `LoadingPlaceholder` / `ErrorPlaceholder` 占位组件
