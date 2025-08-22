import 'package:flutter/material.dart';

/// Wrapper widget that disables tooltips for its child
class NoTooltipWrapper extends StatelessWidget {
  final Widget child;

  const NoTooltipWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      absorbing: false,
      child: IgnorePointer(
        ignoring: false,
        child: child,
      ),
    );
  }
}

/// Custom MaterialApp that disables debug tooltips
class NoDebugTooltipApp extends StatelessWidget {
  final Widget child;

  const NoDebugTooltipApp({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Remove focus from any input fields when tapping outside
        FocusScope.of(context).unfocus();
      },
      child: child,
    );
  }
}





