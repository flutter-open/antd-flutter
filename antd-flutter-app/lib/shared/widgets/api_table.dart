import 'package:antd_flutter_plus/antd_flutter_plus.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/components/demos/demo_models.dart';

/// 组件 API 文档表：属性、说明、类型、默认值、版本。
class AntdApiTable extends StatelessWidget {
  const AntdApiTable({super.key, required this.entries});

  final List<AntdApiDocEntry> entries;

  @override
  Widget build(BuildContext context) {
    final AntThemeData theme = AntTheme.of(context);
    return AntTable<AntdApiDocEntry>(
      dataSource: entries,
      rowKey: (AntdApiDocEntry entry) => entry.property,
      bordered: true,
      size: AntTableSize.middle,
      columns: <AntTableColumn<AntdApiDocEntry>>[
        AntTableColumn<AntdApiDocEntry>(
          title: '属性',
          width: 150,
          cell: (BuildContext context, AntdApiDocEntry entry, int index) {
            return Text(
              entry.property,
              style: TextStyle(
                fontFamily: theme.fontFamilyCode,
                fontSize: theme.font.fontSizeSM,
                color: theme.colorText,
              ),
            );
          },
        ),
        AntTableColumn<AntdApiDocEntry>(
          title: '说明',
          cell: (BuildContext context, AntdApiDocEntry entry, int index) {
            return Text(
              entry.description ?? '-',
              style: TextStyle(
                fontSize: theme.font.fontSizeSM,
                color: theme.colorTextSecondary,
              ),
            );
          },
        ),
        AntTableColumn<AntdApiDocEntry>(
          title: '类型',
          width: 180,
          cell: (BuildContext context, AntdApiDocEntry entry, int index) {
            return Text(
              entry.type,
              style: TextStyle(
                fontFamily: theme.fontFamilyCode,
                fontSize: theme.font.fontSizeSM,
                color: theme.colorPrimary,
              ),
            );
          },
        ),
        AntTableColumn<AntdApiDocEntry>(
          title: '默认值',
          width: 120,
          cell: (BuildContext context, AntdApiDocEntry entry, int index) {
            return Text(
              entry.defaultValue ?? '-',
              style: TextStyle(
                fontFamily: theme.fontFamilyCode,
                fontSize: theme.font.fontSizeSM,
                color: theme.colorTextTertiary,
              ),
            );
          },
        ),
        AntTableColumn<AntdApiDocEntry>(
          title: '版本',
          width: 90,
          cell: (BuildContext context, AntdApiDocEntry entry, int index) {
            return Text(
              entry.version ?? '-',
              style: TextStyle(
                fontFamily: theme.fontFamilyCode,
                fontSize: theme.font.fontSizeSM,
                color: theme.colorTextTertiary,
              ),
            );
          },
        ),
      ],
    );
  }
}
