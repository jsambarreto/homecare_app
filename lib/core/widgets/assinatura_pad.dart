import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Abre um diálogo para captura de assinatura manuscrita e retorna os bytes PNG
/// (ou `null` caso o usuário cancele).
Future<Uint8List?> capturarAssinaturaDialog(
  BuildContext context, {
  required String titulo,
  String? subtitulo,
}) {
  return showDialog<Uint8List>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _AssinaturaDialog(titulo: titulo, subtitulo: subtitulo),
  );
}

class _AssinaturaDialog extends StatefulWidget {
  final String titulo;
  final String? subtitulo;

  const _AssinaturaDialog({required this.titulo, this.subtitulo});

  @override
  State<_AssinaturaDialog> createState() => _AssinaturaDialogState();
}

class _AssinaturaDialogState extends State<_AssinaturaDialog> {
  final List<List<Offset>> _tracos = [];
  int _versao = 0;
  Size _canvasSize = Size.zero;
  bool _exportando = false;

  Offset _limitar(Offset pos) {
    return Offset(
      pos.dx.clamp(0.0, _canvasSize.width),
      pos.dy.clamp(0.0, _canvasSize.height),
    );
  }

  void _onPanStart(DragStartDetails details) {
    if (_canvasSize == Size.zero) return;
    setState(() {
      _tracos.add([_limitar(details.localPosition)]);
      _versao++;
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_canvasSize == Size.zero || _tracos.isEmpty) return;
    setState(() {
      _tracos.last.add(_limitar(details.localPosition));
      _versao++;
    });
  }

  void _onTapUp(TapUpDetails details) {
    if (_canvasSize == Size.zero) return;
    setState(() {
      _tracos.add([_limitar(details.localPosition)]);
      _versao++;
    });
  }

  void _desfazer() {
    if (_tracos.isEmpty) return;
    setState(() {
      _tracos.removeLast();
      _versao++;
    });
  }

  void _limpar() {
    if (_tracos.isEmpty) return;
    setState(() {
      _tracos.clear();
      _versao++;
    });
  }

  Future<Uint8List?> _exportarPng() async {
    if (_tracos.isEmpty || _canvasSize.width <= 0 || _canvasSize.height <= 0) {
      return null;
    }

    const pixelRatio = 2.0;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.scale(pixelRatio, pixelRatio);

    final strokePaint = Paint()
      ..color = const Color(0xFF111827)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = const Color(0xFF111827)
      ..style = PaintingStyle.fill;

    for (final traco in _tracos) {
      if (traco.isEmpty) continue;
      if (traco.length == 1) {
        canvas.drawCircle(traco.first, 1.5, dotPaint);
        continue;
      }
      final path = Path()..moveTo(traco.first.dx, traco.first.dy);
      for (var i = 1; i < traco.length; i++) {
        path.lineTo(traco[i].dx, traco[i].dy);
      }
      canvas.drawPath(path, strokePaint);
    }

    final picture = recorder.endRecording();
    final image = await picture.toImage(
      (_canvasSize.width * pixelRatio).round(),
      (_canvasSize.height * pixelRatio).round(),
    );
    try {
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      return byteData?.buffer.asUint8List();
    } finally {
      image.dispose();
      picture.dispose();
    }
  }

  Future<void> _confirmar() async {
    if (_tracos.isEmpty) return;
    setState(() => _exportando = true);
    try {
      final bytes = await _exportarPng();
      if (!mounted) return;
      if (bytes == null || bytes.isEmpty) {
        setState(() => _exportando = false);
        return;
      }
      Navigator.of(context).pop(bytes);
    } catch (e) {
      if (mounted) {
        setState(() => _exportando = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao gerar imagem da assinatura: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.titulo,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              if (widget.subtitulo != null) ...[
                const SizedBox(height: 4),
                Text(
                  widget.subtitulo!,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: cs.onSurfaceVariant),
                ),
              ],
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  const height = 210.0;
                  _canvasSize = Size(width, height);

                  return SizedBox(
                    width: width,
                    height: height,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTapUp: _exportando ? null : _onTapUp,
                              onPanStart: _exportando ? null : _onPanStart,
                              onPanUpdate: _exportando ? null : _onPanUpdate,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: cs.outlineVariant),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: CustomPaint(
                                  size: Size(width, height),
                                  painter: _AssinaturaPainter(
                                    tracos: _tracos,
                                    versao: _versao,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Linha guia apenas visual (não entra no PNG exportado)
                          Positioned(
                            left: 24,
                            right: 24,
                            bottom: 42,
                            child: IgnorePointer(
                              child: Column(
                                children: [
                                  const Divider(
                                    height: 1,
                                    thickness: 1,
                                    color: Color(0xFFD1D5DB),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Assine acima desta linha',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  TextButton.icon(
                    onPressed: (_tracos.isEmpty || _exportando)
                        ? null
                        : _desfazer,
                    icon: const Icon(Icons.undo, size: 18),
                    label: const Text('Desfazer'),
                  ),
                  TextButton.icon(
                    onPressed: (_tracos.isEmpty || _exportando)
                        ? null
                        : _limpar,
                    icon: const Icon(Icons.delete_outline, size: 18),
                    label: const Text('Limpar'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: _exportando
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: const Text('Cancelar'),
                  ),
                  const SizedBox(width: 12),
                  FilledButton.icon(
                    onPressed: (_tracos.isEmpty || _exportando)
                        ? null
                        : _confirmar,
                    icon: _exportando
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check),
                    label: const Text('Confirmar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AssinaturaPainter extends CustomPainter {
  final List<List<Offset>> tracos;
  final int versao;

  _AssinaturaPainter({required this.tracos, required this.versao});

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = const Color(0xFF111827)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = const Color(0xFF111827)
      ..style = PaintingStyle.fill;

    for (final traco in tracos) {
      if (traco.isEmpty) continue;
      if (traco.length == 1) {
        canvas.drawCircle(traco.first, 1.5, dotPaint);
        continue;
      }
      final path = Path()..moveTo(traco.first.dx, traco.first.dy);
      for (var i = 1; i < traco.length; i++) {
        path.lineTo(traco[i].dx, traco[i].dy);
      }
      canvas.drawPath(path, strokePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _AssinaturaPainter oldDelegate) {
    return oldDelegate.versao != versao;
  }
}
