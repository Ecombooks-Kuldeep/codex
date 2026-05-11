import 'package:astro_numina/features/numerology/domain/numerology_profile.dart';
import 'package:pdf/widgets.dart' as pw;

class ReportService {
  Future<List<int>> buildPdf(NumerologyProfile profile) async {
    final pdf = pw.Document();
    pdf.addPage(pw.Page(build: (_) => pw.Column(children: [
      pw.Text('Astro Numina Numerology Report', style: pw.TextStyle(fontSize: 24)),
      pw.Text('Life Path: ${profile.lifePath}'),
      pw.Text('Driver / Conductor: ${profile.driver} / ${profile.conductor}'),
      pw.Text('Lucky colors: ${profile.luckyColors.join(', ')}'),
      pw.Text('Missing numbers: ${profile.missingNumbers.join(', ')}'),
    ])));
    return pdf.save();
  }
}
