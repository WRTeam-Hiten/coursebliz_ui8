// ────────────────────────────────────────────────────────────────
// HomeScreen
// Scaffold > AppBar (app name) > Center > welcome message
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ── AppBar ──
    return Scaffold(
      appBar: AppBar(title: Text(LabelKeys.appName.tr)),
      // ── Body ──
      body: Center(
        child: Text(
          LabelKeys.welcomeMessage.tr,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
