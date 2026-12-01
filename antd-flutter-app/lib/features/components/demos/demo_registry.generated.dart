// GENERATED CODE - DO NOT EDIT.
// 执行 `./scripts/sync_demos.sh` 重新生成。

import 'demo_models.dart';

import 'button/basic_button_demo.dart' as demo_button_basic;
import 'button/icon_button_demo.dart' as demo_button_icon;
import 'button/loading_button_demo.dart' as demo_button_loading;

final List<AntdComponentDemo> antdComponentDemos = <AntdComponentDemo>[
  AntdComponentDemo(
    id: 'button',
    title: 'Button',
    category: '通用',
    order: 10,
    description: '按钮用于开始一个即时操作。',
    showcases: <AntdDemoShowcase>[
      AntdDemoShowcase(
        name: 'basic',
        title: '基础用法',
        description: '按钮的基础用法，通过 type 切换主次按钮。',
        assetPath: AntdDemoAssets.pathFor('button', 'basic'),
        builder: demo_button_basic.buildDemo,
        apiDocs: <AntdApiDocEntry>[
          AntdApiDocEntry(
            property: 'type',
            type: 'AntButtonType',
            defaultValue: 'normal',
            description: '按钮类型，可选 normal / primary / dashed / link / text。',
          ),
          AntdApiDocEntry(
            property: 'size',
            type: 'AntButtonSize',
            defaultValue: 'middle',
            description: '按钮尺寸，可选 large / middle / small。',
          ),
          AntdApiDocEntry(
            property: 'danger',
            type: 'bool',
            defaultValue: 'false',
            description: '是否为危险按钮。',
          ),
          AntdApiDocEntry(
            property: 'disabled',
            type: 'bool',
            defaultValue: 'false',
            description: '是否禁用按钮。',
          ),
          AntdApiDocEntry(
            property: 'loading',
            type: 'bool',
            defaultValue: 'false',
            description: '是否显示加载状态。',
          ),
          AntdApiDocEntry(
            property: 'onTap',
            type: 'VoidCallback?',
            defaultValue: 'null',
            description: '点击按钮时触发的回调。',
          ),
        ],
      ),
      AntdDemoShowcase(
        name: 'icon',
        title: '图标按钮',
        description: '通过 icon 与 iconPlacement 控制图标位置。',
        assetPath: AntdDemoAssets.pathFor('button', 'icon'),
        builder: demo_button_icon.buildDemo,
        apiDocs: <AntdApiDocEntry>[
          AntdApiDocEntry(
            property: 'type',
            type: 'AntButtonType',
            defaultValue: 'normal',
            description: '按钮类型，可选 normal / primary / dashed / link / text。',
          ),
          AntdApiDocEntry(
            property: 'size',
            type: 'AntButtonSize',
            defaultValue: 'middle',
            description: '按钮尺寸，可选 large / middle / small。',
          ),
          AntdApiDocEntry(
            property: 'danger',
            type: 'bool',
            defaultValue: 'false',
            description: '是否为危险按钮。',
          ),
          AntdApiDocEntry(
            property: 'disabled',
            type: 'bool',
            defaultValue: 'false',
            description: '是否禁用按钮。',
          ),
          AntdApiDocEntry(
            property: 'loading',
            type: 'bool',
            defaultValue: 'false',
            description: '是否显示加载状态。',
          ),
          AntdApiDocEntry(
            property: 'onTap',
            type: 'VoidCallback?',
            defaultValue: 'null',
            description: '点击按钮时触发的回调。',
          ),
        ],
      ),
      AntdDemoShowcase(
        name: 'loading',
        title: '加载状态',
        description: 'loading 展示进行中状态，disabled 禁用交互。',
        assetPath: AntdDemoAssets.pathFor('button', 'loading'),
        builder: demo_button_loading.buildDemo,
        apiDocs: <AntdApiDocEntry>[
          AntdApiDocEntry(
            property: 'type',
            type: 'AntButtonType',
            defaultValue: 'normal',
            description: '按钮类型，可选 normal / primary / dashed / link / text。',
          ),
          AntdApiDocEntry(
            property: 'size',
            type: 'AntButtonSize',
            defaultValue: 'middle',
            description: '按钮尺寸，可选 large / middle / small。',
          ),
          AntdApiDocEntry(
            property: 'danger',
            type: 'bool',
            defaultValue: 'false',
            description: '是否为危险按钮。',
          ),
          AntdApiDocEntry(
            property: 'disabled',
            type: 'bool',
            defaultValue: 'false',
            description: '是否禁用按钮。',
          ),
          AntdApiDocEntry(
            property: 'loading',
            type: 'bool',
            defaultValue: 'false',
            description: '是否显示加载状态。',
          ),
          AntdApiDocEntry(
            property: 'onTap',
            type: 'VoidCallback?',
            defaultValue: 'null',
            description: '点击按钮时触发的回调。',
          ),
        ],
      ),
    ],
  ),
];
