import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_localizations.dart';

class IssuePage extends StatelessWidget {
  const IssuePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(AppLocalizations.of(context)!.navIssue));
  }
}
