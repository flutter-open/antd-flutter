# 11 · 组件 Demo

> 第三轮·功能 | 里程碑 M3 | 前置：08,10

---

## 目标

组件详情页：可交互 Demo + 源码查看 + API 文档表，仿 ant.design 组件文档页。

**核心原则**：所有组件 Demo 完全自研实现，仿 ant.design 组件文档页的交互与布局；antd_flutter_plus 的 example 代码仅作编写参考，不复制使用。源码查看展示的是自研 Demo 的源码（见步骤 08 资产化方案）。

---

## 页面结构

```
┌─────────────────────────────┐
│ Button                      │  ← 组件名 + 描述
├─────────────────────────────┤
│ ┌─ Demo 区 ────────────────┐│
│ │  [可交互的组件示例]       ││  ← 真实运行
│ │                          ││
│ ├──────────────────────────┤│
│ │  <> 查看源码  ⛶ 全屏     ││  ← 工具栏
│ └──────────────────────────┘│
├─────────────────────────────┤
│ API                         │
│ ┌────────┬──────┬─────────┐│
│ │ 属性    │ 说明  │ 类型     ││  ← API 表格
│ ├────────┼──────┼─────────┤│
│ │ type   │ 类型 │ string  ││
│ └────────┴──────┴─────────┘│
└─────────────────────────────┘
```

---

## 执行步骤

### 1. Demo 渲染区

`lib/features/components/demos/component_demo_page.dart`：
- 从 `antdComponentDemos` 注册表取 `AntdDemoShowcase.builder` 直接渲染自研可交互 Widget
- Demo 区容器：带边框、浅灰背景、居中布局

### 2. 源码查看

- 点击「查看源码」展开 CodeBlock（步骤 08 产出）
- 从 `assetPath` 加载自研 Demo 源码文本（资产化后的 .txt）
- 支持复制

### 3. 全屏预览

- 点击「全屏」进入全屏模式，仅展示 Demo
- ESC / 返回按钮退出

### 4. API 文档表

`lib/shared/widgets/api_table.dart`：
- 数据来源：生成的注册表 `AntdDemoShowcase.apiDocs` 字段，内容来自手工维护的 `api_docs/<组件>.json`（见 08）
- 表格列：属性名、说明、类型、默认值
- 使用 antd_flutter_plus 的 `AntTable`（由独立包 `antd_table` re-export，无需单独依赖）

### 5. 多 Demo 支持

一个组件可有多个 Demo（如 Button 的基础用法、图标按钮、加载中等）：
- `AntdComponentDemo` 含 `showcases: List<AntdDemoShowcase>`
- 每个 AntdDemoShowcase 独立 Demo 区 + 源码
- 每个 AntdDemoShowcase 有 `name` 字段（小写 kebab-case，用于 URL）

### 6. Demo 级深链接（`demo` 参数处理）

`ComponentDemoPage` 接收可选 `demo` 参数（路由 `/components/:id/:demo`）：

**进入页面时定位：**
- 有 `demo` 参数：遍历 `showcases` 找到 `name == demo` 的 AntdDemoShowcase
  - 使用 `ScrollController` + `GlobalKey` 滚动到对应 Demo 区
  - 滚动后给该 Demo 区加高亮边框/背景渐变动画（2s 后淡出）
- 无 `demo` 参数：正常从顶部展示
- `demo` 参数不匹配任何 AntdDemoShowcase：回退到顶部展示，控制台打 warning

**URL 可分享：**
- 每个 Demo 区标题旁有锚点图标，点击复制当前 Demo 的完整 URL 到剪贴板
- Web 端：点击锚点同步更新浏览器地址栏（`AntdNavigator.replaceComponentDemo(context, id, demo)`），支持分享/收藏
- 移动端：仅复制 URL，Toast 提示「链接已复制」

**外部直达场景：**
- 独立包/组件库文档中的链接指向 `https://flutter-open.github.io/antd-flutter/app/components/<id>/<demo>`（path 策略无 /#/，见 06 步骤 3）
- 用户点击后浏览器直达对应 Demo 并高亮（见 05 步骤 7「Demo 级深链接约定」）

---

## 验证清单

- [ ] Demo 区组件可交互（点击/输入等）
- [ ] 源码展开/收起/复制正常
- [ ] API 表格渲染正确
- [ ] 多 Demo 组件展示完整
- [ ] 全屏模式可用
- [ ] 带 `demo` 参数进入时滚动定位到指定 Demo 并高亮
- [ ] 不存在的 `demo` 参数回退顶部展示不报错
- [ ] 点击锚点图标复制 Demo URL（Web 端同步地址栏）

---

## 产出

- `lib/features/components/demos/component_demo_page.dart`
- `lib/shared/widgets/api_table.dart`
- 全屏预览功能