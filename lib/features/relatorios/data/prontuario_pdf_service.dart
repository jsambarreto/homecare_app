import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/features/perfil/presentation/providers/perfil_provider.dart';

class ProntuarioPdfService {
  static Future<void> visualizarProntuario({
    required Paciente paciente,
    required List<Anamnese> anamneses,
    required List<Evolucoe> evolucoes,
    DadosProfissional? profissional,
    Uint8List? assinaturaProfissionalBytes,
    Map<String, Uint8List> assinaturasPacientesPorEvolucao = const {},
  }) async {
    final pdf = pw.Document();
    final df = DateFormat('dd/MM/yyyy HH:mm');
    final ultimaAnamnese = anamneses.isNotEmpty ? anamneses.first : null;

    final cpfProfissional =
        (profissional?.cpf != null && profissional!.cpf!.trim().isNotEmpty)
        ? profissional.cpf!.trim()
        : 'Não informado';

    final temAssinaturaProf =
        assinaturaProfissionalBytes != null &&
        assinaturaProfissionalBytes.isNotEmpty;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          if (profissional != null) ...[
            pw.Text(
              profissional.nomeCompleto.toUpperCase(),
              style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
            ),
            pw.Text(
              [
                profissional.especialidade,
                if (profissional.registroFormatado != null)
                  profissional.registroFormatado!,
                'CPF: $cpfProfissional',
              ].join('  •  '),
              style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
            ),
            if (profissional.enderecoCompleto != null &&
                profissional.enderecoCompleto!.trim().isNotEmpty)
              pw.Text(
                'Endereço: ${profissional.enderecoCompleto}',
                style: const pw.TextStyle(
                  fontSize: 8.5,
                  color: PdfColors.grey700,
                ),
              ),
            pw.SizedBox(height: 8),
          ],
          pw.Header(
            level: 0,
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'PRONTUÁRIO DE ATENDIMENTO DOMICILIAR',
                  style: pw.TextStyle(
                    fontSize: 14,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  df.format(DateTime.now()),
                  style: const pw.TextStyle(
                    fontSize: 9,
                    color: PdfColors.grey700,
                  ),
                ),
              ],
            ),
          ),
          pw.Container(
            width: double.infinity,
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
                pw.SizedBox(height: 3),
                if (paciente.cpf != null && paciente.cpf!.trim().isNotEmpty)
                  pw.Text('CPF: ${paciente.cpf!.trim()}'),
                pw.Text('Endereço: ${paciente.enderecoCompleto}'),
                if (paciente.telefone != null &&
                    paciente.telefone!.trim().isNotEmpty)
                  pw.Text('Telefone: ${paciente.telefone!.trim()}'),
              ],
            ),
          ),
          pw.SizedBox(height: 16),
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
          pw.Text(
            'HISTÓRICO DE EVOLUÇÕES CLÍNICAS (${evolucoes.length})',
            style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
          ),
          pw.Divider(),
          if (evolucoes.isEmpty)
            pw.Text('Nenhuma evolução registrada.')
          else
            ...evolucoes.map((ev) {
              final assPac = assinaturasPacientesPorEvolucao[ev.id];
              return pw.Container(
                width: double.infinity,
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
                    if (assPac != null && assPac.isNotEmpty) ...[
                      pw.SizedBox(height: 8),
                      pw.Divider(color: PdfColors.grey300, height: 8),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Image(
                            pw.MemoryImage(assPac),
                            height: 36,
                            fit: pw.BoxFit.contain,
                          ),
                          pw.Container(
                            width: 180,
                            decoration: const pw.BoxDecoration(
                              border: pw.Border(
                                top: pw.BorderSide(
                                  color: PdfColors.grey600,
                                  width: 0.7,
                                ),
                              ),
                            ),
                          ),
                          pw.SizedBox(height: 2),
                          pw.Text(
                            'Assinatura do paciente / responsável',
                            style: const pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.grey700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              );
            }),
          pw.SizedBox(height: temAssinaturaProf ? 24 : 44),
          pw.Center(
            child: pw.Column(
              children: [
                if (temAssinaturaProf) ...[
                  pw.Image(
                    pw.MemoryImage(assinaturaProfissionalBytes),
                    width: 180,
                    height: 55,
                    fit: pw.BoxFit.contain,
                  ),
                  pw.SizedBox(height: 2),
                ],
                pw.Container(
                  width: 240,
                  decoration: const pw.BoxDecoration(
                    border: pw.Border(top: pw.BorderSide()),
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  profissional?.nomeCompleto ?? 'Assinatura do Profissional',
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
                if (profissional?.registroFormatado != null)
                  pw.Text(
                    profissional!.registroFormatado!,
                    style: const pw.TextStyle(
                      fontSize: 8.5,
                      color: PdfColors.grey700,
                    ),
                  ),
                pw.Text(
                  'CPF: $cpfProfissional',
                  style: const pw.TextStyle(
                    fontSize: 8.5,
                    color: PdfColors.grey700,
                  ),
                ),
              ],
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
