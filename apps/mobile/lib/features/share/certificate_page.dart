import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:hive/hive.dart';

import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../study/widgets/card_parts.dart';
import '../study/widgets/ticket.dart';
import 'certificate.dart';
import 'share_image.dart';
import '../../theme/motion.dart';

/// Preview of the certificate of a passed exam, to share it.
class CertificatePage extends StatefulWidget {
  const CertificatePage({
    super.key,
    required this.level,
    required this.score,
    required this.total,
    required this.date,
  });

  final String level;
  final int score, total;
  final DateTime date;

  @override
  State<CertificatePage> createState() => _CertificatePageState();
}

class _CertificatePageState extends State<CertificatePage> {
  static const _nameKey = 'certificate_name';

  final _meta = Hive.box('srs_meta');
  late final _name = TextEditingController(
    text: _meta.get(_nameKey) is String ? _meta.get(_nameKey) as String : '',
  );
  final _picture = GlobalKey();
  var _shape = CertificateShape.post;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _share() async {
    if (_busy) return;
    setState(() => _busy = true);
    final messenger = ScaffoldMessenger.of(context);
    var sent = false;
    try {
      final boundary =
          _picture.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 2);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      sent = await shareImage(
        bytes!.buffer.asUint8List(),
        'kippu-${widget.level.toLowerCase()}.png',
        tr.certShareText(widget.level),
      );
    } catch (e) {
      debugPrint('Could not share the certificate: $e');
    }
    if (!sent) {
      messenger.showSnackBar(SnackBar(content: Text(tr.shareFailed)));
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.transparent,
    appBar: AppBar(
      title: Text(
        tr.certificate.toUpperCase(),
        style: KText.label(color: KColors.ink, size: 13),
      ),
      leading: KIconButton(
        icon: Icons.arrow_back,
        onPressed: () => Navigator.of(context).maybePop(),
      ),
    ),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 22, 48),
            children: [
              DecoratedBox(
                decoration: framed(shadow: 6),
                child: Padding(
                  padding: const EdgeInsets.all(cardFrameWidth),
                  child: FittedBox(
                    child: RepaintBoundary(
                      key: _picture,
                      child: Certificate(
                        level: widget.level,
                        score: widget.score,
                        total: widget.total,
                        date: widget.date,
                        dateLabel: MaterialLocalizations.of(
                          context,
                        ).formatCompactDate(widget.date),
                        name: _name.text,
                        shape: _shape,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  for (final (shape, label) in const [
                    (CertificateShape.post, 'Instagram'),
                    (CertificateShape.wide, 'LinkedIn'),
                  ]) ...[
                    if (shape == CertificateShape.wide)
                      const SizedBox(width: 12),
                    Expanded(
                      child: Semantics(
                        button: true,
                        selected: _shape == shape,
                        child: Pressable(
                          onTap: () => setState(() => _shape = shape),
                          child: StubButton(label, filled: _shape == shape),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              DecoratedBox(
                decoration: framed(shadow: 0),
                child: TextField(
                  controller: _name,
                  maxLength: 40,
                  textCapitalization: TextCapitalization.words,
                  style: KText.serif(size: 18),
                  cursorColor: KColors.ink,
                  decoration: InputDecoration(
                    hintText: tr.certName,
                    counterText: '',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(14),
                  ),
                  onChanged: (v) {
                    _meta.put(_nameKey, v);
                    setState(() {});
                  },
                ),
              ),
              const SizedBox(height: 16),
              Pressable(
                onTap: _share,
                child: Opacity(
                  opacity: _busy ? 0.35 : 1,
                  child: StubButton(tr.share, filled: true),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
