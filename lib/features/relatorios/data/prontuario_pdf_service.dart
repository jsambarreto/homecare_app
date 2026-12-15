import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../core/database/app_database.dart';

class ProntuarioPdfService {
  static Future<void> visualizarProntuario({
    required Paciente paciente,
    required List<Anamnese> anamneses,
    required List<Evolucoe> evolucoes,
  }) async {
    final pdf = pw.Document();
    final df = DateFormat('dd/MM/yyyy HH:mm');
    final ultimaAnamnese = anamneses.isNotEmpty ? anamneses.first : null;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          // Cabeçalho
          pw.Header(
            level: 0,
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'PRONTUÁRIO DE ATENDIMENTO DOMICILIAR',
                  style: pw.TextStyle(
                    fontSize: 15,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  df.format(DateTime.now()),
                  style: const pw.TextStyle(
                    fontSize: 10,
                    color: PdfColors.grey700,
                  ),
                ),
              ],
            ),
          ),

          // Dados do Paciente
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              color: PdfColors.grey100,
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'Paciente: ${paciente.nomeCompleto}',
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text('Endereço: ${paciente.enderecoCompleto}'),
                if (paciente.telefone != null)
                  pw.Text('Telefone: ${paciente.telefone}'),
              ],
            ),
          ),
          pw.SizedBox(height: 16),

          // Anamnese
          pw.Text(
            'ANAMNESE / AVALIAÇÃO INICIAL',
            style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
          ),
          pw.Divider(),
          if (ultimaAnamnese == null)
            pw.Text('Nenhuma anamnese registrada.')
          else ...[
            pw.Text('Data: ${df.format(ultimaAnamnese.dataAvaliacao)}'),
            pw.SizedBox(height: 4),
            pw.Text('Queixa Principal: ${ultimaAnamnese.queixaPrincipal}'),
            if (ultimaAnamnese.diagnosticoClinico != null)
              pw.Text(
                'Diagnóstico Clínico: ${ultimaAnamnese.diagnosticoClinico}',
              ),
            if (ultimaAnamnese.comorbidadesAlergias != null)
              pw.Text(
                'Comorbidades / Alergias: ${ultimaAnamnese.comorbidadesAlergias}',
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.red900,
                ),
              ),
          ],
          pw.SizedBox(height: 20),

          // Evoluções Clínicas
          pw.Text(
            'HISTÓRICO DE EVOLUÇÕES CLÍNICAS (${evolucoes.length})',
            style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
          ),
          pw.Divider(),
          if (evolucoes.isEmpty)
            pw.Text('Nenhuma evolução registrada.')
          else
            ...evolucoes.map(
              (ev) => pw.Container(
                margin: const pw.EdgeInsets.only(bottom: 10),
                padding: const pw.EdgeInsets.all(8),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey400),
                  borderRadius: pw.BorderRadius.circular(4),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          df.format(ev.dataAtendimento),
                          style: pw.TextStyle(
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                        pw.Text(
                          ev.finalizado ? 'FINALIZADA' : 'RASCUNHO',
                          style: pw.TextStyle(
                            fontSize: 9,
                            color: ev.finalizado
                                ? PdfColors.green800
                                : PdfColors.orange800,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(ev.descricaoClinica),
                  ],
                ),
              ),
            ),
        ],
      ),
    );

    await Printing.layoutPdf(
      name: 'prontuario_${paciente.nomeCompleto.replaceAll(' ', '_')}.pdf',
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }
}
