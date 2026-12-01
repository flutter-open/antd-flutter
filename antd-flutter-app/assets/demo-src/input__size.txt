// @demo: size
// @title: 三种尺寸
// @description: 通过 size 设置大、中、小三种尺寸。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class SizeInputDemo extends StatelessWidget {
  const SizeInputDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 280,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          AntInput(size: AntInputSize.large, placeholder: 'Large'),
          SizedBox(height: 12),
          AntInput(placeholder: 'Middle'),
          SizedBox(height: 12),
          AntInput(size: AntInputSize.small, placeholder: 'Small'),
        ],
      ),
    );
  }
}

Widget buildDemo(BuildContext context) => const SizeInputDemo();
