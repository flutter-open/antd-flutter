// @demo: loading
// @title: 确认加载
// @description: 设置 confirmLoading 让确认按钮进入加载状态。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

class LoadingModalDemo extends StatefulWidget {
  const LoadingModalDemo({super.key});

  @override
  State<LoadingModalDemo> createState() => _LoadingModalDemoState();
}

class _LoadingModalDemoState extends State<LoadingModalDemo> {
  bool _open = false;
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AntButton(
          onTap: () => setState(() => _open = true),
          child: const Text('提交操作'),
        ),
        AntModal(
          open: _open,
          title: '确认提交',
          content: const Text('提交后将无法修改，请确认。'),
          confirmLoading: _loading,
          onOk: () {
            setState(() => _loading = true);
            Future<void>.delayed(const Duration(seconds: 1), () {
              if (!mounted) return;
              setState(() {
                _loading = false;
                _open = false;
              });
            });
          },
          onCancel: () => setState(() => _open = false),
        ),
      ],
    );
  }
}

Widget buildDemo(BuildContext context) => const LoadingModalDemo();
