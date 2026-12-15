import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:homecare_app/core/database/app_database.dart';
import 'package:homecare_app/features/perfil/presentation/providers/perfil_provider.dart';

class ReciboPdfService {
  static Future<void> emitirRecibo({
    required Pagamento pagamento,
    required Paciente paciente,
    DadosProfissional? profissional,
  }) async {
    final pdf = pw.Document();
    final df = DateFormat('dd/MM/yyyy');
    final moeda = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final dataRef = pagamento.dataPagamento ?? pagamento.dataVencimento;

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            if (profissional != null) ...[
              pw.Text(
                profissional.nomeCompleto.toUpperCase(),
                style: pw.TextStyle(
                  fontSize: 13,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text(
                [
                  profissional.especialidade,
                  if (profissional.registroFormatado != null)
                    profissional.registroFormatado!,
                ].join('  •  '),
                style: const pw.TextStyle(
                  fontSize: 10,
                  color: PdfColors.grey700,
                ),
              ),
              pw.Divider(height: 20),
            ],
            pw.Center(
              child: pw.Text(
                'RECIBO DE PRESTAÇÃO DE SERVIÇOS DE SAÚDE',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.SizedBox(height: 24),
            pw.Container(
              width: double.infinity,
              padding: const pw.EdgeInsets.all(16),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey600),
                borderRadius: pw.BorderRadius.circular(6),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        'VALOR: ${moeda.format(pagamento.valor)}',
                        style: pw.TextStyle(
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text('Data: ${df.format(dataRef)}'),
                    ],
                  ),
                  pw.Divider(height: 24),
                  pw.Text(
                    'Recebi de ${paciente.nomeCompleto} a importância de '
                    '${moeda.format(pagamento.valor)}, referente a serviços de '
                    'atendimento domiciliar em saúde.',
                    style: const pw.TextStyle(fontSize: 12, lineSpacing: 4),
                  ),
                  pw.SizedBox(height: 12),
                  if (pagamento.formaPagamento != null)
                    pw.Text(
                      'Forma de pagamento: ${pagamento.formaPagamento!.toUpperCase()}',
                      style: const pw.TextStyle(fontSize: 11),
                    ),
                  pw.Text(
                    'Endereço do atendimento: ${paciente.enderecoCompleto}',
                    style: const pw.TextStyle(fontSize: 11),
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 60),
            pw.Center(
              child: pw.Column(
                children: [
                  pw.Container(
                    width: 240,
                    decoration: const pw.BoxDecoration(
                      border: pw.Border(top: pw.BorderSide()),
                    ),
                  ),
                  pw.SizedBox(height: 6),
                  pw.Text(
                    profissional?.nomeCompleto ?? 'Assinatura do Profissional',
                  ),
                  if (profissional?.registroFormatado != null)
                    pw.Text(
                      profissional!.registroFormatado!,
                      style: const pw.TextStyle(
                        fontSize: 9,
                        color: PdfColors.grey700,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    await Printing.layoutPdf(
      name: 'recibo_${paciente.nomeCompleto.replaceAll(' ', '_')}.pdf',
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }
}
