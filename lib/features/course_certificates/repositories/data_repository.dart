// ────────────────────────────────────────────────────────────────
// CourseCertificatesRepository
// Demo Course Certificates data, taken from the Figma design. Swapping in a
// real API only changes the method bodies — they keep returning the same
// models.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/features/course_certificates/models/course_certificate.dart';

class CourseCertificatesRepository {
  const CourseCertificatesRepository();

  /// The certificate the open course awards, after the network delay
  /// (AppDelays.network). Throws when it cannot be loaded.
  Future<CourseCertificate> fetchCertificate() async {
    await Future<void>.delayed(AppDelays.network);
    return const CourseCertificate(title: 'Advance UI/UX Figma Designer');
  }
}
