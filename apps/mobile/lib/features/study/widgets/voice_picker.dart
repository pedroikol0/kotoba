import 'package:flutter/material.dart';
import '../../../l10n/locale_controller.dart';
import '../../../theme/app_theme.dart';
import '../speech.dart';

/// Bottom sheet to choose the Japanese voice; tapping a voice plays a sample.
Future<void> showVoicePicker(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: KColors.card,
    shape: Border(top: BorderSide(color: KColors.ink, width: 4)),
    isScrollControlled: true,
    builder: (_) => const _VoiceSheet(),
  );
}

class _VoiceSheet extends StatefulWidget {
  const _VoiceSheet();

  @override
  State<_VoiceSheet> createState() => _VoiceSheetState();
}

class _VoiceSheetState extends State<_VoiceSheet> {
  late final Future<List<String>> _voices = Speech.instance.voices();

  @override
  Widget build(BuildContext context) {
    final current = Speech.instance.voice;
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 26, 28, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr.voiceTitle.toUpperCase(),
                style: KText.label(color: KColors.ink),
              ),
              const SizedBox(height: 4),
              Text(
                tr.voiceHint,
                style: KText.serif(
                  size: 15,
                  color: KColors.inkSoft,
                  style: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 16),
              Flexible(
                child: FutureBuilder<List<String>>(
                  future: _voices,
                  builder: (context, snap) {
                    if (!snap.hasData) {
                      return const Padding(
                        padding: EdgeInsets.all(24),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    final voices = snap.data!;
                    if (voices.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          tr.noJapaneseVoices,
                          style: KText.serif(size: 15),
                        ),
                      );
                    }
                    return ListView(
                      shrinkWrap: true,
                      children: [
                        for (final v in voices)
                          ListTile(
                            dense: true,
                            title: Text(v, style: KText.serif(size: 17)),
                            subtitle: v.startsWith('Google')
                                ? Text(
                                    tr.onlineVoice,
                                    style: KText.serif(
                                      size: 12,
                                      color: KColors.inkFaint,
                                      style: FontStyle.italic,
                                    ),
                                  )
                                : null,
                            trailing: v == current
                                ? Icon(Icons.check, color: KColors.ink)
                                : null,
                            onTap: () async {
                              await Speech.instance.setVoice(v);
                              await Speech.instance.speak(
                                Speech.sample,
                                voice: v,
                              );
                              setState(() {});
                            },
                          ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
