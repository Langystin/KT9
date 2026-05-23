import 'package:flutter/material.dart';
import 'presentation/pages/user_list_page.dart';
import 'presentation/view_models/user_list_widget_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: UserListPage(
        widgetModelFactory: defaultUserListWidgetModelFactory,
      ),
    );
  }
}
