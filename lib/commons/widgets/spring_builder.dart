// ────────────────────────────────────────────────────────────────
// SpringBuilder
// An implicit animation on a spring: builds from a number that follows
// [target] there on [spring]. The first build sits at [target] without moving;
// when [target] changes the number springs to the new one, from where it is and
// at the speed it has, so a change that arrives half way carries on instead of
// restarting. It is unbounded, so an underdamped spring can take the number
// past the target before it settles. A phone set to reduce motion jumps there.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/widgets.dart';

import '../utils/spring_animation.dart';

class SpringBuilder extends StatefulWidget {
  const SpringBuilder({
    super.key,
    required this.target,
    required this.spring,
    required this.builder,
    this.child,
  });

  final double target;
  final SpringDescription spring;
  final ValueWidgetBuilder<double> builder;

  // Built once, and handed to [builder] to put in its tree.
  final Widget? child;

  @override
  State<SpringBuilder> createState() => _SpringBuilderState();
}

class _SpringBuilderState extends State<SpringBuilder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _value = AnimationController.unbounded(
    vsync: this,
    value: widget.target,
  );

  @override
  void didUpdateWidget(SpringBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.target == oldWidget.target) return;

    if (MediaQuery.disableAnimationsOf(context)) {
      _value.value = widget.target;
    } else {
      _value.springTo(widget.target, widget.spring);
    }
  }

  @override
  void dispose() {
    _value.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _value,
      child: widget.child,
      builder: (context, child) => widget.builder(context, _value.value, child),
    );
  }
}
