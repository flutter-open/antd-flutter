// @demo: banner
// @title: 顶部公告
// @description: 设置 banner 后作为顶部公告展示，无边框与圆角。
// @order: 30
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class BannerAlertDemo extends StatelessWidget {
  const BannerAlertDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AntAlert(
          banner: true,
          message: '系统将于今晚 23:00 进行维护，请提前保存工作。',
          showIcon: true,
        ),
        SizedBox(height: 12),
        AntAlert(
          banner: true,
          type: AntAlertType.warning,
          message: '当前网络较慢，部分数据可能延迟加载。',
          showIcon: true,
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const BannerAlertDemo();
