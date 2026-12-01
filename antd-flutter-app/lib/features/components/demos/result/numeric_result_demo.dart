// @demo: numeric
// @title: 数字结果
// @description: 404、403、500 状态以数字大字展示。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class NumericResultDemo extends StatelessWidget {
  const NumericResultDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AntResult(
          status: AntResultStatus.notFound,
          title: '页面不存在',
          subTitle: '请检查地址是否正确，或返回首页。',
        ),
        SizedBox(height: 24),
        AntResult(
          status: AntResultStatus.forbidden,
          title: '无访问权限',
          subTitle: '请联系管理员开通权限。',
        ),
        SizedBox(height: 24),
        AntResult(
          status: AntResultStatus.serverError,
          title: '服务器错误',
          subTitle: '服务暂时不可用，请稍后重试。',
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const NumericResultDemo();
