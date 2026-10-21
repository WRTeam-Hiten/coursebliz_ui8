// ────────────────────────────────────────────────────────────────
// AuthForm
// The Form (with an AutofillGroup) around the fields of a sign-in screen or
// sheet. Its fields are not flagged while the user first fills them in; once
// [showErrors] is set (on the first submit) they re-check as they change.
// Local state: none (the screen owns the form key and the flag).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

/// A Form whose fields validate on every change once [showErrors] is set.
class AuthForm extends StatelessWidget {
  /// Wraps [child]'s fields in the form identified by [formKey].
  const AuthForm({
    required this.formKey,
    required this.showErrors,
    required this.child,
    super.key,
  });

  /// The key the screen validates and resets the form through.
  final GlobalKey<FormState> formKey;

  /// Whether the fields show their errors (set on the first submit).
  final bool showErrors;

  /// The fields.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      autovalidateMode: showErrors
          ? AutovalidateMode.always
          : AutovalidateMode.disabled,
      child: AutofillGroup(child: child),
    );
  }
}
