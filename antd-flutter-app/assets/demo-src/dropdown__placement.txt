// @demo: placement
// @title: 弹出位置
// @description: 通过 placement 设置下拉菜单的弹出方向。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class PlacementDropdownDemo extends StatelessWidget {
  const PlacementDropdownDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 8,
      runSpacing: 8,
      children: <Widget>[
        AntDropdown(
          placement: AntDropdownPlacement.bottomLeft,
          items: <AntDropdownItem>[
            AntDropdownItem(key: '1', label: '左下'),
          ],
          child: AntButton(child: Text('左下')),
        ),
        AntDropdown(
          placement: AntDropdownPlacement.bottomRight,
          items: <AntDropdownItem>[
            AntDropdownItem(key: '1', label: '右下'),
          ],
          child: AntButton(child: Text('右下')),
        ),
        AntDropdown(
          placement: AntDropdownPlacement.topLeft,
          items: <AntDropdownItem>[
            AntDropdownItem(key: '1', label: '左上'),
          ],
          child: AntButton(child: Text('左上')),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const PlacementDropdownDemo();
