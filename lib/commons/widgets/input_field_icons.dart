// ────────────────────────────────────────────────────────────────
// Input field icons
// Iconsax-style 24×24 icons exported from Figma's "Input Field"
// component (user, sms, lock, eye-slash), tinted per field state
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class InputFieldIcon extends StatelessWidget {
  const InputFieldIcon.user({super.key, required this.color})
    : _asset = 'assets/images/input_user.svg';

  const InputFieldIcon.lock({super.key, required this.color})
    : _asset = 'assets/images/input_lock.svg';

  const InputFieldIcon.eyeSlash({super.key, required this.color})
    : _asset = 'assets/images/input_eye_slash.svg';

  final String _asset;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      _asset,
      width: 24,
      height: 24,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}

// Figma's "sms" icon is two vector layers (envelope + flap) inside a 24×24
// frame, so they're placed at their exact Figma offsets.
class InputEmailIcon extends StatelessWidget {
  const InputEmailIcon({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final colorFilter = ColorFilter.mode(color, BlendMode.srcIn);
    return SizedBox(
      width: 24,
      height: 24,
      child: Stack(
        children: [
          Positioned(
            left: 1.25,
            top: 2.75,
            child: SvgPicture.asset(
              'assets/images/input_sms_body.svg',
              colorFilter: colorFilter,
            ),
          ),
          Positioned(
            left: 6.25,
            top: 9.25,
            child: SvgPicture.asset(
              'assets/images/input_sms_flap.svg',
              colorFilter: colorFilter,
            ),
          ),
        ],
      ),
    );
  }
}

// Figma only defines the hidden (eye-slash) state; the revealed state keeps
// a Material eye until a matching Figma icon exists.
class InputVisibilityIcon extends StatelessWidget {
  const InputVisibilityIcon({
    super.key,
    required this.obscured,
    required this.color,
  });

  final bool obscured;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return obscured
        ? InputFieldIcon.eyeSlash(color: color)
        : Icon(Icons.visibility_outlined, size: 24, color: color);
  }
}
