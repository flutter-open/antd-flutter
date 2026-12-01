// @demo: file-list
// @title: 已上传列表
// @description: 通过 defaultFileList 展示已有文件。
// @order: 20
import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

Widget buildDemo(BuildContext context) {
  return const AntUpload<String>(
    defaultFileList: <AntUploadFile<String>>[
      AntUploadFile<String>(uid: '1', name: '设计规范.pdf', size: 102400),
      AntUploadFile<String>(uid: '2', name: '封面.png', size: 204800),
    ],
  );
}
