import 'package:flutter/material.dart';
import 'package:interview_task/utils/common_text_widgets.dart';

class SettingsView extends StatelessWidget {
  final String mockUserName = "John Doe";

  const SettingsView({super.key});
  @override
  Widget build(BuildContext context) {
    final CommonTextWidgets commonText = CommonTextWidgets();
    final theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: commonText.textInter(
          text: "Welcome to $mockUserName's Settings",
          size: 18,
          color: theme.textTheme.titleMedium?.color ?? Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
