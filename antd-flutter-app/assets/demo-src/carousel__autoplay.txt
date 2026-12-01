// @demo: autoplay
// @title: 自动轮播
// @description: 开启 autoplay 与无限循环。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  final theme = AntTheme.of(context);
  return SizedBox(
    height: 160,
    child: AntCarousel(
      autoplay: true,
      loop: true,
      arrows: true,
      children: <Widget>[
        for (var i = 0; i < 3; i++)
          Container(
            color: i.isEven ? theme.colorPrimaryBg : theme.colorFillSecondary,
            alignment: Alignment.center,
            child: Text('自动轮播 ${i + 1}', style: const TextStyle(fontSize: 18)),
          ),
      ],
    ),
  );
}
