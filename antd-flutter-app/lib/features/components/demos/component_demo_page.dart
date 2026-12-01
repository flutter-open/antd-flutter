import 'package:material_ui/material_ui.dart';

class ComponentDemoPage extends StatelessWidget {
  const ComponentDemoPage({super.key, required this.id, this.demo});

  final String id;
  final String? demo;

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('$id${demo == null ? '' : ' / $demo'}'));
  }
}
