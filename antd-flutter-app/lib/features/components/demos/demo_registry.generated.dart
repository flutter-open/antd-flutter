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
];
