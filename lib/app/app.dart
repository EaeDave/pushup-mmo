import 'package:flutter/material.dart';

import '../features/bootstrap/bootstrap_screen.dart';
import 'theme.dart';

class PushQuestApp extends StatelessWidget {
  const PushQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PushQuest',
      debugShowCheckedModeBanner: false,
      theme: buildPushQuestTheme(),
      home: const BootstrapScreen(),
    );
  }
}
