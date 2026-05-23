import 'package:flutter/material.dart';
import 'package:elementary/elementary.dart';
import '../presentation/pages/user_list_page.dart';
import '../presentation/view_models/user_list_widget_model.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User List App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: UserListPage(
        widgetModelFactory: defaultUserListWidgetModelFactory,
      ),
    );
  }
}