import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_localizations.dart';

class ComponentsOverviewPage extends StatelessWidget {
  const ComponentsOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(AppLocalizations.of(context)!.navComponents));
  }
}
