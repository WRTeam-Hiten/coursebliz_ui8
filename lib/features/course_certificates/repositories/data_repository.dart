// ────────────────────────────────────────────────────────────────
// CourseCertificatesRepository
// Dummy Course Certificates data, taken from the Figma design. Swapping in a
// real API only changes this file — the methods keep returning the same
// models.
// ────────────────────────────────────────────────────────────────
import '../models/course_certificate.dart';

class CourseCertificatesRepository {
  const CourseCertificatesRepository();

  CourseCertificate getCertificate() =>
      const CourseCertificate(title: 'Advance UI/UX Figma Designer');
}
