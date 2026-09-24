// ────────────────────────────────────────────────────────────────
// HomeScreen
// Scrollable column: blue header with featured courses, then the
// category grid
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/home_category_section.dart';
import '../widgets/home_style.dart';
import '../widgets/home_top_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);

    // White status bar icons over the blue header.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: colorScheme.primaryFixed,
        body: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [HomeTopSection(), HomeCategorySection()],
          ),
        ),
      ),
    );
  }
}
