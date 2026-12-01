// GENERATED CODE - DO NOT EDIT.
// 执行 `./scripts/sync_demos.sh` 重新生成。

import 'demo_models.dart';

import 'button/basic_button_demo.dart' as demo_button_basic;
import 'button/color_variant_button_demo.dart' as demo_button_color_variant;
import 'button/icon_button_demo.dart' as demo_button_icon;
import 'button/icon_placement_button_demo.dart' as demo_button_icon_placement;
import 'button/size_button_demo.dart' as demo_button_size;
import 'button/loading_button_demo.dart' as demo_button_loading;
import 'button/ghost_button_demo.dart' as demo_button_ghost;
import 'button/block_button_demo.dart' as demo_button_block;
import 'button/disabled_button_demo.dart' as demo_button_disabled;
import 'button/multiple_button_demo.dart' as demo_button_multiple;
import 'button/danger_button_demo.dart' as demo_button_danger;
import 'button/gradient_button_demo.dart' as demo_button_linear_gradient;
import 'icon/basic_icon_demo.dart' as demo_icon_basic;
import 'icon/spin_icon_demo.dart' as demo_icon_spin;
import 'icon/rotate_icon_demo.dart' as demo_icon_rotate;
import 'icon/two_tone_icon_demo.dart' as demo_icon_two_tone;
import 'typography/basic_typography_demo.dart' as demo_typography_basic;
import 'typography/text_link_typography_demo.dart' as demo_typography_text_link;
import 'typography/copyable_typography_demo.dart' as demo_typography_copyable;
import 'typography/editable_typography_demo.dart' as demo_typography_editable;
import 'typography/ellipsis_typography_demo.dart' as demo_typography_ellipsis;

final List<AntdComponentDemo> antdComponentDemos = <AntdComponentDemo>[
  AntdComponentDemo(
    id: 'button',
    title: 'Button',
    subtitle: '按钮',
    category: '通用',
    order: 10,
    description: '按钮用于开始一个即时操作。',
    whenToUse: <String>[
      '标记了一个（或封装一组）操作命令，响应用户点击行为，触发相应的业务逻辑。',
      '主按钮：用于主行动点，一个操作区域只能有一个主按钮。',
      '默认按钮：用于没有主次之分的一组行动点。',
      '虚线按钮：常用于添加操作。',
      '文本按钮：用于最次级的行动点。',
      '链接按钮：一般用于链接，即导航至某位置。',
      '以及四种状态属性与上面配合使用：危险、幽灵、禁用、加载中。',
    ],
    showcases: <AntdDemoShowcase>[
      AntdDemoShowcase(
        name: 'basic',
        title: '语法糖',
        description:
            '通过 type 语法糖，使用预设的按钮样式：主按钮、次按钮、虚线按钮、文本按钮和链接按钮。推荐主按钮在同一个操作区域最多出现一次。',
        assetPath: AntdDemoAssets.pathFor('button', 'basic'),
        builder: demo_button_basic.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'color-variant',
        title: '颜色与变体',
        description: '同时设置 color 和 variant 属性，可以衍生出更多的变体按钮。',
        assetPath: AntdDemoAssets.pathFor('button', 'color-variant'),
        builder: demo_button_color_variant.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'icon',
        title: '按钮图标',
        description: '可以通过 icon 属性添加图标。',
        assetPath: AntdDemoAssets.pathFor('button', 'icon'),
        builder: demo_button_icon.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'icon-placement',
        title: '按钮图标位置',
        description: '通过设置 iconPlacement 为 start 或 end 分别设置按钮图标的位置。',
        assetPath: AntdDemoAssets.pathFor('button', 'icon-placement'),
        builder: demo_button_icon_placement.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'size',
        title: '按钮尺寸',
        description: '按钮有大、中、小三种尺寸。通过设置 size 为 large、small 分别把按钮设为大、小尺寸。若不设置 size，则尺寸默认为 middle。',
        assetPath: AntdDemoAssets.pathFor('button', 'size'),
        builder: demo_button_size.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'loading',
        title: '加载中状态',
        description: '添加 loading 属性即可让按钮处于加载状态，loading.icon 可以自定义加载图标，最后三个按钮演示点击后进入加载状态。',
        assetPath: AntdDemoAssets.pathFor('button', 'loading'),
        builder: demo_button_loading.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'ghost',
        title: '幽灵按钮',
        description: '幽灵按钮将按钮的内容反色，背景变为透明，常用在有色背景上。',
        assetPath: AntdDemoAssets.pathFor('button', 'ghost'),
        builder: demo_button_ghost.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'block',
        title: 'Block 按钮',
        description: 'block 属性将使按钮适合其父宽度。',
        assetPath: AntdDemoAssets.pathFor('button', 'block'),
        builder: demo_button_block.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'disabled',
        title: '不可用状态',
        description: '添加 disabled 属性即可让按钮处于不可用状态，同时按钮样式也会改变。',
        assetPath: AntdDemoAssets.pathFor('button', 'disabled'),
        builder: demo_button_disabled.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'multiple',
        title: '多个按钮组合',
        description:
            '按钮组合使用时，推荐使用 1 个主操作 + n 个次操作，3 个以上操作时把更多操作放到 Dropdown 中组合使用。',
        assetPath: AntdDemoAssets.pathFor('button', 'multiple'),
        builder: demo_button_multiple.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'danger',
        title: '危险按钮',
        description: '在 4.0 之后，危险成为一种按钮属性而不是按钮类型。',
        assetPath: AntdDemoAssets.pathFor('button', 'danger'),
        builder: demo_button_danger.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'linear-gradient',
        title: '渐变按钮',
        description: '自定义为渐变背景按钮。',
        assetPath: AntdDemoAssets.pathFor('button', 'linear-gradient'),
        builder: demo_button_linear_gradient.buildDemo,
      ),
    ],
    apiDocs: <AntdApiDocEntry>[
      AntdApiDocEntry(
        property: 'type',
        type: 'primary | dashed | link | text | default',
        defaultValue: 'default',
        description: '语法糖，设置按钮类型。当设置 variant 与 color 时以后者为准',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'color',
        type: 'default | primary | danger | PresetColors',
        defaultValue: 'variant="solid" 时为 primary',
        description: '设置按钮的颜色',
        version: '5.21.0',
      ),
      AntdApiDocEntry(
        property: 'variant',
        type: 'outlined | dashed | solid | filled | text | link',
        defaultValue: '-',
        description: '设置按钮的变体',
        version: '5.21.0',
      ),
      AntdApiDocEntry(
        property: 'size',
        type: 'large | middle | small',
        defaultValue: 'middle',
        description: '设置按钮大小',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'shape',
        type: 'normal | circle | round | square',
        defaultValue: 'normal',
        description: '设置按钮形状',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'icon',
        type: 'Widget',
        defaultValue: '-',
        description: '设置按钮的图标组件',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'iconPlacement',
        type: 'start | end',
        defaultValue: 'start',
        description: '设置按钮图标组件的位置',
        version: '5.17.0',
      ),
      AntdApiDocEntry(
        property: 'loading',
        type: 'bool',
        defaultValue: 'false',
        description: '设置按钮载入状态',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'disabled',
        type: 'bool',
        defaultValue: 'false',
        description: '设置按钮失效状态',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'danger',
        type: 'bool',
        defaultValue: 'false',
        description: '语法糖，设置危险按钮。当设置 color 时会以后者为准',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'ghost',
        type: 'bool',
        defaultValue: 'false',
        description: '幽灵属性，使按钮背景透明',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'block',
        type: 'bool',
        defaultValue: 'false',
        description: '将按钮宽度调整为其父宽度的选项',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'onTap',
        type: 'VoidCallback',
        defaultValue: '-',
        description: '点击按钮时的回调',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'autoInsertSpace',
        type: 'bool',
        defaultValue: 'true',
        description: '自动在两个汉字之间添加空格，可通过该属性关闭',
        version: '5.17.0',
      ),
      AntdApiDocEntry(
        property: 'href',
        type: 'String',
        defaultValue: '-',
        description: '点击跳转的地址，指定此属性 button 的行为和 a 链接一致',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'target',
        type: 'String',
        defaultValue: '-',
        description: '相当于 a 链接的 target 属性，href 存在时生效',
        version: null,
      ),
    ],
  ),
  AntdComponentDemo(
    id: 'icon',
    title: 'Icon',
    subtitle: '图标',
    category: '通用',
    order: 20,
    description: '语义化的矢量图形。',
    whenToUse: <String>[
      '使用图标标识对象、状态或操作，帮助用户快速识别。',
      '常用图标遵循 Ant Design 图标库，保持语义一致。',
      '纯装饰性图标可省略 semanticLabel，功能性图标应提供无障碍描述。',
    ],
    showcases: <AntdDemoShowcase>[
      AntdDemoShowcase(
        name: 'basic',
        title: '基本用法',
        description: '通过 AntdIcon 与 AntIcons 使用语义化矢量图标，可设置尺寸与颜色。',
        assetPath: AntdDemoAssets.pathFor('icon', 'basic'),
        builder: demo_icon_basic.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'spin',
        title: '旋转',
        description: '通过 RotationTransition 让图标持续旋转，常用于加载状态。',
        assetPath: AntdDemoAssets.pathFor('icon', 'spin'),
        builder: demo_icon_spin.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'rotate',
        title: '旋转角度',
        description: '通过 Transform.rotate 为图标设置固定旋转角度。',
        assetPath: AntdDemoAssets.pathFor('icon', 'rotate'),
        builder: demo_icon_rotate.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'two-tone',
        title: '双色图标',
        description: '使用 AntIconsTwotone 渲染双色 SVG 图标，可通过 twoToneColor 调整主色。',
        assetPath: AntdDemoAssets.pathFor('icon', 'two-tone'),
        builder: demo_icon_two_tone.buildDemo,
      ),
    ],
    apiDocs: <AntdApiDocEntry>[
      AntdApiDocEntry(
        property: 'icon',
        type: 'Object',
        defaultValue: '-',
        description: '图标定义，IconData（TTF）或 String（TwoTone SVG 资产）',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'size',
        type: 'double',
        defaultValue: '24',
        description: '图标尺寸（逻辑像素）',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'color',
        type: 'Color',
        defaultValue: '继承 IconTheme',
        description: '图标颜色，仅 TTF 模式生效',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'twoToneColor',
        type: 'Color',
        defaultValue: '-',
        description: '双色图标主色，仅 TwoTone 模式生效',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'semanticLabel',
        type: 'String',
        defaultValue: '-',
        description: '无障碍语义描述',
        version: null,
      ),
    ],
  ),
  AntdComponentDemo(
    id: 'typography',
    title: 'Typography',
    subtitle: '排版',
    category: '通用',
    order: 30,
    description: '文本的基本格式。',
    whenToUse: <String>[
      '当需要展示标题、段落、列表内容时使用。',
      '当需要展示文本的复制、编辑、省略能力时使用。',
      '标题层级用于构建页面的信息结构，避免跳级使用。',
    ],
    showcases: <AntdDemoShowcase>[
      AntdDemoShowcase(
        name: 'basic',
        title: '基础用法',
        description: '使用 AntTitle 与 AntParagraph 展示标题和段落，标题支持 h1 到 h5 五个层级。',
        assetPath: AntdDemoAssets.pathFor('typography', 'basic'),
        builder: demo_typography_basic.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'text-link',
        title: '文本与链接',
        description: '通过 type、code、mark、underline、delete、strong、keyboard、italic 等属性组合出丰富的文本样式。',
        assetPath: AntdDemoAssets.pathFor('typography', 'text-link'),
        builder: demo_typography_text_link.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'copyable',
        title: '可复制',
        description: '设置 copyable 后文本右侧出现复制按钮，点击即可复制内容。',
        assetPath: AntdDemoAssets.pathFor('typography', 'copyable'),
        builder: demo_typography_copyable.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'editable',
        title: '可编辑',
        description: '设置 editable 后文本可进入编辑态，桌面端支持编辑与取消。',
        assetPath: AntdDemoAssets.pathFor('typography', 'editable'),
        builder: demo_typography_editable.buildDemo,
      ),
      AntdDemoShowcase(
        name: 'ellipsis',
        title: '省略',
        description: '使用 ellipsis 配置限制显示行数，支持展开/收起与自定义后缀。',
        assetPath: AntdDemoAssets.pathFor('typography', 'ellipsis'),
        builder: demo_typography_ellipsis.buildDemo,
      ),
    ],
    apiDocs: <AntdApiDocEntry>[
      AntdApiDocEntry(
        property: 'text',
        type: 'String?',
        defaultValue: null,
        description: '文本内容',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'child',
        type: 'Widget?',
        defaultValue: null,
        description: '自定义子组件',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'type',
        type: 'AntTypographyType?',
        defaultValue: null,
        description: '文本类型：次要、成功、警告、危险',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'disabled',
        type: 'bool',
        defaultValue: null,
        description: '是否禁用',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'copyable',
        type: 'bool',
        defaultValue: null,
        description: '是否可复制',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'copyConfig',
        type: 'AntCopyConfig?',
        defaultValue: null,
        description: '复制配置，可自定义复制文本、图标与提示',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'editable',
        type: 'bool',
        defaultValue: null,
        description: '是否可编辑',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'editConfig',
        type: 'AntEditConfig?',
        defaultValue: null,
        description: '编辑配置',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'ellipsis',
        type: 'AntEllipsisConfig?',
        defaultValue: null,
        description: '省略配置，支持多行、展开与后缀',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'code',
        type: 'bool',
        defaultValue: null,
        description: '是否用代码样式展示',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'mark',
        type: 'bool',
        defaultValue: null,
        description: '是否添加标记样式',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'underline',
        type: 'bool',
        defaultValue: null,
        description: '是否添加下划线',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'delete',
        type: 'bool',
        defaultValue: null,
        description: '是否添加删除线',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'strong',
        type: 'bool',
        defaultValue: null,
        description: '是否加粗',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'keyboard',
        type: 'bool',
        defaultValue: null,
        description: '是否用键盘样式展示',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'italic',
        type: 'bool',
        defaultValue: null,
        description: '是否斜体',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'selectable',
        type: 'bool',
        defaultValue: null,
        description: '是否可选中文本',
        version: null,
      ),
      AntdApiDocEntry(
        property: 'onTap',
        type: 'VoidCallback?',
        defaultValue: null,
        description: '点击回调',
        version: null,
      ),
    ],
  ),
];
