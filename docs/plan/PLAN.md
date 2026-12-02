# Antd Flutter App — 执行计划（主入口）

> 基于 `antd_flutter_plus` 组件库，使用 Flutter 开发全平台组件展示 App。
> 仿造 https://ant.design/ 官网功能，本项目为 antd_flutter_plus 的官方示例与文档载体。
> 最终放置到 `antd-flutter` 仓库根目录下的 `antd-flutter-app/`（不覆盖仓库其他子包）。

---

## 执行路线图

按 **基础 → 框架 → 功能 → 发布** 四轮递进，每轮产出可独立验证：

```
第一轮·基础(01-02)    项目能跑起来
    ↓
第二轮·框架(03-06)    主题/语言/路由/骨架就绪
    ↓
第三轮·功能(07-15)    分屏/资产化/核心页面可用
    ↓
第四轮·发布(16-18)    Web 分包/适配/CI 交付
```

**执行规则**：
- 每个文件是一个可独立执行的任务单元，按编号顺序执行
- 执行前先读 `00-规范与约定.md`（全局常量、优先规则、技术栈）
- 每步完成后执行该文件内的验证标准，通过再进入下一步
- 遇到需确认事项（三方库引入等），按优先规则 #6/#7 处理

---

## 步骤进度总览

> 任务续接时先看此表定位进度，再打开对应步骤文件执行。
> 标记规则：`[ ]` 未开始 → `[~]` 进行中 → `[x]` 已完成；完成时改 `[x]` 并在行尾补日期。

> 状态审计（2026-12-02）：01–16 已完成并在 `feature-app` 落地；17、18 的代码/配置已完成，但性能验收（60fps、内存、首屏 <3s）与 GitHub Actions 实跑尚未验证，故标记为进行中。
>
> 与原计划的实现偏差：
> - 组件 Demo 已扩展到 100 个组件 / 262 个 Demo（原计划以 Button 为主）。
> - Web 宽屏使用顶部导航，桌面端使用左侧导航，窄屏使用底部导航；Web 移动端预览已移除。
> - Web 构建统一 `--pwa-strategy=none`，并注销旧 Service Worker，避免 deferred 分包缓存错配。
> - App 通过 `antd-flutter-app/pubspec_overrides.yaml` 使用仓库内 21 个子包，而非 pub.dev 版本。
> - 主题/动画统一接入 `AntSeedToken` 与 motion token；页面切换、卡片 hover 等已增加过渡。

**第一轮·基础**
- [x] 01 项目创建（M1）
- [x] 02 依赖与目录（M1）

**第二轮·框架**
- [x] 03 状态与主题（M1）
- [x] 04 国际化（M1）
- [x] 05 路由与导航 + 页面占位（M1）
- [x] 06 应用骨架 + 本地打包（M1）

**第三轮·功能**
- [x] 07 折叠屏适配（M6）
- [x] 08 源码资产化（M2）
- [x] 09 首页
- [x] 10 组件总览（M3）
- [x] 11 组件 Demo（M3）
- [x] 12 主题编辑器（M4）
- [x] 13 设计指南
- [x] 14 问题反馈（M5）
- [x] 15 设置页

**第四轮·发布**
- [x] 16 Web 分包
- [~] 17 适配与性能（M6）
- [~] 18 CI 与打包（M7）

**附录**（参考方案，非执行步骤，不需勾选）
- A1 源码同步技术方案 —— 步骤 08 执行时参考
- A2 组件沉淀机制 —— 组件沉淀回流时参考
- A3 开发工具脚本 —— 待确认项通知脚本

---

## 文件索引

### 共享规范
| 文件 | 内容 | 何时读 |
|------|------|--------|
| [00-规范与约定.md](00-规范与约定.md) | 全局常量、优先规则、技术栈、目录结构、分支策略 | 每步执行前 |

### 第一轮·基础（项目骨架可运行）
| # | 文件 | 产出 | 里程碑 |
|---|------|------|--------|
| 01 | [项目创建](01-项目创建.md) | Flutter 项目 + 显示名 + 图标 + keystore | M1 部分 |
| 02 | [依赖与目录](02-依赖与目录.md) | pubspec 依赖 + 目录结构 + 组件清单 | M1 部分 |

### 第二轮·框架（底层基建，必须先完成）
| # | 文件 | 产出 | 里程碑 |
|---|------|------|--------|
| 03 | [状态与主题](03-状态与主题.md) | Riverpod Provider + `AntSeedToken`/`AntThemeData` + 暗黑模式 | M1 |
| 04 | [国际化](04-国际化.md) | i18n 框架 + 中/繁/英 ARB + 持久化 | M1 |
| 05 | [路由与导航](05-路由与导航.md) | go_router 路由 + ShellRoute 导航壳 + 7 个页面占位 + 全平台深链接 | M1 |
| 06 | [应用骨架](06-应用骨架.md) | 主题/语言/路由整合 + 窗口/Web/隐私/深链接接线 + 本地打包 | M1 |

### 第三轮·功能（分屏与资产化先行，再做页面）
| # | 文件 | 产出 | 里程碑 |
|---|------|------|--------|
| 07 | [折叠屏适配](07-折叠屏适配.md) | `ComponentsSplitView`（`AntSplitter`）+ `AntResponsive` 折叠/断点 + 旋转统一处理 | M6 |
| 08 | [源码资产化](08-源码同步.md) | 自研 Demo 源码资产化 + 注册表/资产自动生成 + CodeBlock | M2 |
| 09 | [首页](09-首页.md) | Hero + 特性卡片 + 快速入口 | — |
| 10 | [组件总览](10-组件总览.md) | 总览页 + 搜索/分类/双栏选中 | M3 |
| 11 | [组件Demo](11-组件Demo.md) | Demo 页 + 源码/API 表 + Demo 级深链接 | M3 |
| 12 | [主题编辑器](12-主题编辑器.md) | Token 编辑 + 实时预览 + 导出 | M4 |
| 13 | [设计指南](13-设计指南.md) | 色彩/字体/原则展示页 | — |
| 14 | [问题反馈](14-问题反馈.md) | 提交/列表/详情/评论 + Token 双模式 | M5 |
| 15 | [设置页](15-设置页.md) | 语言/主题/身份/信息/升级检查（GitHub Releases，非 Web） | — |

### 第四轮·发布（优化与交付）
| # | 文件 | 产出 | 里程碑 |
|---|------|------|--------|
| 16 | [Web分包](16-Web分包.md) | DeferredPage + 路由级 deferred import（依赖总览页已存在） | — |
| 17 | [适配与性能](17-适配与性能.md) | 全平台验证 + 屏幕旋转 + 性能优化 | M6 |
| 18 | [CI与打包](18-CI与打包.md) | GitHub Actions CI + 全平台打包矩阵 + Release | M7 |

### 附录（参考方案，非执行步骤）
| 文件 | 内容 |
|------|------|
| [A1-源码同步技术方案.md](A1-源码同步技术方案.md) | 自研 Demo 源码资产化技术方案 |
| [A2-组件沉淀机制.md](A2-组件沉淀机制.md) | 沉淀回流流程与分支操作 |
| [A3-开发工具脚本.md](A3-开发工具脚本.md) | 待确认事项通知脚本（非 App 功能） |

---

## 里程碑

| 里程碑 | 内容 | 验收标准 | 对应步骤 |
|--------|------|---------|---------|
| M1 | 项目骨架可运行 | macOS/Web 启动、iOS（有签名证书时）启动；导航/主题/语言切换正常；图标/名称就位；Web/macOS release 包可构建（iOS 视证书条件） | 01-06 |
| M2 | 源码资产化展示可用 | 自研 Demo 运行代码与展示源码一致，资产化脚本校验通过 | 08 |
| M3 | 组件展示可用 | 总览页 + ≥10 个组件 Demo 可交互 | 10-11 |
| M4 | 主题配置器可用 | Token 编辑实时预览，配置可导出 | 12 |
| M5 | 问题反馈可用 | Issue API 提交成功并返回编号 | 14 |
| M6 | 折叠屏适配完成 | Android/iPhone Duo 真机展开/折叠布局正确切换；iPad 分屏、手机旋转布局正确 | 07, 17 |
| M7 | 全平台发布就绪 | CI 打包多平台产物并发布 Release | 18 |

---

## 待确认项

- 无。App 图标 SVG 源已确定（`https://gw.alipayobjects.com/zos/rmsportal/KDpgvguMpGfqaHPjicRK.svg`），下载/留白/暗色配置见 02 步骤 4；GitHub owner/repo 为 `flutter-open/antd-flutter`。

---

## 变更记录

> 历史记录：早期条目中的 `easy_split`、`TokenOverrides`、`AntdSplitState` 等设计已被后续「接口校正」条目取代；条目的步骤编号为历史编号或已按当前文件近似映射，细节一律以对应步骤文件为准。

| 日期 | 变更 |
|------|------|
| 2026-12-01 | 初版规划创建（单文件 antd-app.md） |
| 2026-12-01 | 多轮迭代：组件库确认、源码同步方案、Issue 闭环、Token 双模式、分支策略、Web 分包、全平台打包与 CI |
| 2026-12-01 | 拆分为多文件执行计划：主入口 PLAN.md + 18 个执行步骤 + 3 个附录；逻辑由基础到复杂四轮递进；打包策略优化（多格式 + 未配置自动跳过） |
| 2026-12-01 | 折叠屏适配扩展覆盖 iOS（iPhone Duo 预适配 + iPad 分屏 + 屏幕旋转统一处理）；路由新增 Demo 级深链接 `/components/:id/:demo` 供外部包引用 GitHub Pages 直达 |
| 2026-12-01 | iPhone Duo 已上市，Flutter 3.50 提供 Android 一致的 hinge/DisplayFeature 接口，easy_split 已适配；移除全部「预适配/模拟」表述，iOS 折叠检测改为与 Android 同接口 |
| 2026-12-01 | Demo 架构调整：组件库 example 仅作参考不复制，Demo 页完全自研仿 ant.design 文档页；源码查看改为自研源码资产化（assets/demo-src/）；注册表手工维护（ComponentDemo/DemoShowcase，脚本仅校验）——已被下方「源码资产化改为全自动生成」条目取代；CI 构建前自动执行资产化校验 |
| 2026-12-01 | 验证平台收窄：开发机为 Mac，本地验证仅 macOS/Web/iOS 三平台；目标平台不变（六平台），Android/Windows/Linux 适配通过代码审查 + CI 构建验证；00 新增「验证平台」常量，01/09/17/18 相应调整 |
| 2026-12-01 | 主题编辑器 App 级实时反馈：TokenOverrides 提升至 core/theme 层（03 步骤 2），buildLightTheme/DarkTheme 接收 tokenOverrides 参数（03 步骤 4），AntdApp 双 watch themeMode + tokenOverrides（06 步骤 1），编辑器修改 token 后全 App 所有页面样式即时变化（12 步骤 3 重构为全局反馈 + 预览区双层） |
| 2026-12-01 | 国际化辅助生成：04 步骤 1 新增术语对齐（ant.design 官方语言包）+ 繁体 OpenCC 自动生成 + 英文 arb_translate/AI 辅助初稿；步骤 4 注明 flutter_localizations 内置 Material 组件级文案无需 ARB 重复定义 |
| 2026-12-01 | Riverpod 逻辑与页面分离写入规范：00 优先规则新增第 9 条（Provider 独立文件承载状态与业务逻辑，页面 Widget 仅 watch/read 渲染，禁止 build 内业务逻辑与 StatefulWidget+initState 承载业务），技术栈表 Riverpod 行补充说明；各步骤已贯彻（provider 均在 `*_provider.dart`，页面均为 `*_page.dart`） |
| 2026-12-01 | 接口交互异步状态规范：不自研状态类，统一 Riverpod 原生 `AsyncNotifier` + `AsyncValue`（三态内置，`guard()` 自动流转，UI `.when()` 自定义绘制）；00 优先规则第 9 条补充（禁止 FutureBuilder/裸 Future），14 步骤 2 补充 Provider 层约定（IssueListNotifier 等经 GithubApiClient 请求，分页/刷新在 Notifier 内管理） |
| 2026-12-01 | 折叠屏目录与命名改用 split 前缀（对齐三方库 easy_split）：`lib/foldable/` → `lib/split/`，`foldable_provider.dart` → `split_provider.dart`，Provider 类 `FoldState` → `SplitState`；00 目录结构、02 mkdir 命令、06 全部引用同步更新 |
| 2026-12-01 | 自研核心类统一 Antd 前缀命名（00 优先规则第 10 条）：Provider/Notifier（AntdThemeMode/AntdTokenOverrides/AntdSplitState/AntdIssue*Notifier）、常量/工具/客户端类（AntdRoutes/AntdNavigator/AntdGithubConstants/AntdGithubApiClient）、注册表/数据类（AntdComponentDemo/AntdDemoShowcase/AntdApiDocEntry/AntdDemoAssets）；页面 Widget 不加前缀（HomePage/ComponentDemoPage 等）；provider 变量随类名自动带前缀（antdThemeModeProvider/antdTokenOverridesProvider）；文件名不加前缀（按模块语义命名）；03/04/06/07/08/09/10/11/12/13/15/16/A1 全部引用同步 |
| 2026-12-01 | GitHub Issue 模板与组件标签体系（15 新增顶层节）：Issue Forms 模板（component_issue.yml/component_request.yml/config.yml）+ 标题规范 `[组件名] 简述` + 三类标签（comp:\<id\> 组件 / type:\<t\> 类型 / status:\<s\> 状态），实现按组件统计问题数量、按标签检索已解决/未解决（GitHub 原生 `label:comp:x is:open/closed`）；步骤 1 补充标签名常量、步骤 2 补充按组件查询、步骤 4 列表页组件筛选+计数、步骤 6 提交页自动标题前缀+自动 comp 标签 |
| 2026-12-01 | 新增「步骤进度总览」勾选表（18 步骤按四轮分组 + 附录索引），作为任务续接进度锚点；标记规则 `[ ]`/`[~]`/`[x]` 三态 + 完成日期 |
| 2026-12-01 | 打包提前：18 步骤 5（本地打包脚本 build_local）提前至 09 新增步骤 6（M1 达成时验证 release 构建+签名+图标），18 聚焦 CI 自动化（ci.yml/release.yml）与 Release 发布；09 产出/验证清单、18 前置(+09)/目标/验证/产出、PLAN 进度表/M1 验收标准（+release 包可构建）/文件索引同步更新 |
| 2026-12-01 | 新增闪屏与桌面窗口管理：flutter_native_splash（02 新增步骤 5 配置六平台原生闪屏，消除启动白屏）+ window_manager（09 main.dart 桌面端初始化：初始 1280×800/最小 960×600/居中/标题，移动端 Web 条件守卫跳过）；02 依赖清单/验证/产出、09 入口/验证清单、17 桌面验证项、00 技术栈表同步更新 |
| 2026-12-01 | window_manager 中间件隔离 + 设置页平台独属配置：09 新增步骤 2 创建 AntdWindowManager 封装（init/applySize/currentSize/saveCurrentSize/setRememberSize，平台守卫内置，持久化窗口尺寸），main.dart 改调封装；16 新增步骤 3「桌面设置」（仅桌面端显示：窗口尺寸预设紧凑/默认/宽屏/适应屏幕基于分辨率、记住窗口大小开关、当前尺寸展示）+ window_settings_provider + 分组图/验证/产出；00 目录结构 +core/window/、技术栈标注中间件隔离；02 mkdir +lib/core/window；17 桌面验证项引用 AntdWindowManager |
| 2026-12-01 | 隐私政策弹窗（移动端合规检测）：09 新增步骤 4（AntdPrivacyNotifier 持久化同意状态 + AntdPrivacyDialog 全屏弹窗：政策摘要/同意并继续/不同意二次确认退出 + AntdApp 移动端未同意时渲染弹窗不可绕过，桌面/Web 不弹），main.dart 加载隐私状态；16 关于分组加隐私政策查看入口；00 目录结构 +core/privacy/、02 mkdir 同步；新增 l10n key privacyTitle/privacySummary/privacyAgree/privacyDisagree/privacyDisagreeConfirm |
| 2026-12-01 | 全平台深链接支持：选定 app_links（全六平台，替代停滞的 uni_links），05 步骤 5 从预留扩充为完整方案（AntdDeepLinkManager 中间件隔离：初始链接+运行时链接流→go_router，custom scheme `antdflutterapp` 全平台注册表：Android Manifest/iOS·macOS Info.plist/Windows·Linux app_links 自带/Web 无需，https App Links/Universal Links 预留），main.dart 绑定路由；00 技术栈表+目录结构 +core/deeplink/、02 依赖+mkdir、09 入口/验证/产出、03 验证/产出同步更新 |
| 2026-12-01 | 隐私政策静态网页（GitHub Pages 托管）：09 新增步骤 5 编写 `docs/privacy.html`（通用隐私政策模板：信息收集与使用/第三方服务/数据安全/儿童隐私/政策更新/联系方式 + 开源库协议声明表 13 项依赖，纯静态 HTML 内联 CSS 支持 prefers-color-scheme），URL 常量 AntdGithubConstants.privacyPolicyUrl；弹窗摘要区+设置页关于分组「查看完整政策」改 url_launcher（Flutter 官方库，全六平台）打开外部浏览器；原步骤 5-8 顺延 6-9；02 依赖+mkdir docs/、00 技术栈表+目录结构、05 功能 key 汇总登记（+privacyViewFull）、16 隐私入口改 URL、18 build-web 拷贝 privacy.html 至产物+Release 说明同步 |
| 2026-12-01 | 升级检查功能（GitHub Releases 基准，非 Web）：16 新增步骤 6（AntdUpgradeManager 中间件隔离 GitHub Releases API/dio 下载 onReceiveProgress/open_filex 安装，AntdUpgradeNotifier AsyncNotifier 管理检查/下载/安装三阶段状态，平台差异表 Android apk 系统安装器/iOS 降级打开 Release 页/macOS dmg/Windows zip/Linux tar.gz/Web 不接入，升级对话框+进度条 UI），原步骤 6 分组顺延 7；15 AntdGithubConstants +latestRelease/releasePageUrl 端点；02 依赖 +package_info_plus/path_provider/open_filex、mkdir +lib/core/upgrade；00 技术栈表+目录结构同步；05 功能 key 登记 +升级检查 11 key；18 Release 产物命名标注为升级资产匹配依据 |
| 2026-12-01 | Web 去除 /#/ hash 路由：06 步骤 3 main.dart 启用 path URL 策略（AntdWebUrlManager 中间件：flutter_web_plugins usePathUrlStrategy + dart:js_interop 恢复 404 重定向）+ docs/404.html GitHub Pages SPA fallback；05 步骤 5.4/6 与 12 外部直达 URL 同步去 #/；18 build-web 加 --base-href + 拷贝 404.html 至产物；00 技术栈表+目录结构、02 mkdir +lib/core/web 同步 |
| 2026-12-01 | **接口校正（重点）**：按仓库真实 API 重写全计划——`AntdText`→`Text`/`AntTypography`；`AntdButton`/`onPressed`→`AntButton`/`onTap`；`SplitLayout`/`easy_split`→`AntSplitter`+`AntSplitterPanel`；`AppBreakpoints`→`AntBreakpoint`/`AntBreakpoints`/`AntResponsive`；自建 `antd_tokens.dart` + `buildLightTheme(Map)`→`AntSeedToken`+`AntThemeData.light/dark(seed:)`+`AntTheme`+`toThemeData()`；04/06/13/14 整体重写，00 新增「antd_flutter_plus 既有接口（禁止自造）」表 |
| 2026-12-01 | 依赖与工程修正：`go_router ^18`（easy_split_go_router 兼容线）、移除 easy_split、`intl ^0.20.3`、显式声明 `flutter_web_plugins`、新增 `screen_retriever`；`--project-name antd_flutter_app`；applicationId/Bundle ID 手改为 `com.flutter.open.antd`；key.properties `storeFile=keystore/upload-keystore.jks`；删除 Flutter 3.50 已无效的 `synthetic-package` |
| 2026-12-01 | 路由/Web/部署修正：GoRouter 改 `createAppRouter({initialLocation})`，404 fallback 路径作为构造参数恢复（禁止 runApp 前对未 attach router 调 go）；deferred import 改为页面 library + `DeferredPage`；移除已废弃的 `--web-renderer`；App 发布到既有 Pages 站点 `/antd-flutter/app/` 子路径，不覆盖 example 站；CI 扩展既有 `ci.yml`/`deploy.yml` 而非新建覆盖 |
| 2026-12-01 | 主题/升级状态改为 AsyncNotifier + AsyncValue（`AntdThemeMode` 持久化异步读取；`AntdUpgradeCheck` 与下载进度拆分，去掉重复的 phase 枚举）；设置页版本改用 `package_info_plus`，「适应屏幕」改用 `screen_retriever` 物理分辨率；`AntdWindowManager`/升级模块注明条件导入隔离 `dart:io` |
| 2026-12-01 | **实现校正**：生成物改名 `demo_registry.generated.dart`（避免 build_runner 删除孤儿 `.g.dart`）；源码资产改扁平命名 `assets/demo-src/<组件>__<demo>.txt`（Flutter 资源目录不递归打包子目录）；wasm 构建实测不拆 `*.part.wasm`，分包验收改用默认 JS 构建；Pages 404 必须部署到站点根且仅恢复 `/app/` 深链接 |
| 2026-12-01 | **源码资产化改为全自动生成**：Demo 文件为唯一事实源，`tool/gen_demos.dart` 生成 `demo_registry.generated.dart` 与 `assets/demo-src/<组件>__<demo>.txt`；人工只维护 Demo 源码、可选 `manifest.json` 与 `api_docs/*.json`；`sync_demos` 三件套只做薄包装，`--check` 作为 CI 门禁，生成物随 PR 提交；07/A1 重写，11/18/A3/00 目录树同步 |
| 2026-12-01 | App 图标源确定：直接用 Ant Design 官方 Logo SVG（`https://gw.alipayobjects.com/zos/rmsportal/KDpgvguMpGfqaHPjicRK.svg`）；转 PNG 时统一留约 10% 边距（源图贴边，直转会裁切）；新增 iOS 18 暗色/着色图标与 Android 13+ 单色图标（flutter_launcher_icons 0.14 支持），并明确 Android 12 及以下不随系统暗色自动换图标；02/A3/00/01/15 同步 |
| 2026-12-01 | **实现顺序重排（底层先行）**：原 03 路由/04 主题/05 国际化/09 骨架/08 Web 分包 的顺序导致「路由引用未创建的页面、Web 分包引用未创建的页面、主题/语言晚于路由」；重排为 01-02 基础 → 03 主题 → 04 国际化 → 05 路由（含 7 个占位页）→ 06 骨架 → 07 分屏 → 08 资产化 → 09-15 页面 → 16 Web 分包 → 17-18 发布；文件、前置关系、交叉引用、PLAN 路线/索引/里程碑同步 |
| 2026-12-01 | 明确脚本归属：所有生成/辅助脚本与 `tool/` 生成器一律放在 App 目录 `antd-flutter-app/scripts/`、`antd-flutter-app/tool/`，禁止写入组件库仓库根 `scripts/`；00 新增优先规则 11，02/06/08/18/A1/A3 路径与说明同步 |
