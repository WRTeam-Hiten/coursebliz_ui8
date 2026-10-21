// ────────────────────────────────────────────────────────────────
// showDemoNotice
// The tap handler of a button whose action needs a backend this template does
// not have (Share, Download, Like, a video control). It tells the user so with
// a short message. Connecting the real action only changes the button's
// `onTap`.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/commons/widgets/app_snackbar.dart';

void showDemoNotice() => AppSnackbar.showDemo();
