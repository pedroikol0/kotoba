import 'package:flutter/material.dart';
import '../models/kanji.dart';

class KanjiDetailPage extends StatelessWidget {
  final Kanji kanji;

  const KanjiDetailPage({super.key, required this.kanji});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2D2D2D), // Dark gray matching the "premium" feel
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white60),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            _buildHeader(),
            const SizedBox(height: 48),
            _buildSection("MEANINGS", _buildMeanings()),
            const SizedBox(height: 40),
            _buildSection("READINGS", _buildReadings()),
            const SizedBox(height: 40),
            _buildSection("COMMON WORDS", _buildWords()),
            const SizedBox(height: 40),
            _buildSection("EXAMPLES", _buildExamples()),
            const SizedBox(height: 40),
            _buildSection("STROKE ORDER", _buildStrokeOrderPlaceholder()),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              kanji.kanji,
              style: const TextStyle(
                fontSize: 84,
                fontWeight: FontWeight.w500,
                color: Colors.white,
                height: 1,
              ),
            ),
            Text(
              kanji.mainReading,
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white38,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        const SizedBox(width: 24),
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBadge("JLPT ${kanji.jlpt}"),
              const SizedBox(height: 8),
              _buildInfoText("Radical", kanji.radical),
              _buildInfoText("Strokes", "${kanji.strokes}"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.white12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _buildInfoText(String label, String value) {
    return Text(
      "$label: $value",
      style: const TextStyle(
        fontSize: 13,
        color: Colors.white38,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildSection(String title, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            letterSpacing: 2.0,
            color: Colors.white24,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        child,
      ],
    );
  }

  Widget _buildMeanings() {
    return Text(
      kanji.meanings.join(", "),
      style: const TextStyle(
        fontSize: 24,
        color: Colors.white,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  Widget _buildReadings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (kanji.onyomi.isNotEmpty) ...[
          const Text("On'yomi", style: TextStyle(fontSize: 13, color: Colors.white38)),
          const SizedBox(height: 4),
          Text(
            kanji.onyomi.join(" ・ "),
            style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 16),
        ],
        if (kanji.kunyomi.isNotEmpty) ...[
          const Text("Kun'yomi", style: TextStyle(fontSize: 13, color: Colors.white38)),
          const SizedBox(height: 4),
          Text(
            kanji.kunyomi.join(" ・ "),
            style: const TextStyle(fontSize: 20, color: Colors.white70),
          ),
        ],
      ],
    );
  }

  Widget _buildWords() {
    if (kanji.words.isEmpty) return const Text("No words listed", style: TextStyle(color: Colors.white24));
    return Column(
      children: kanji.words.map((w) => Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              w.word,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(w.reading, style: const TextStyle(fontSize: 14, color: Colors.white38)),
                  Text(w.meaning, style: const TextStyle(fontSize: 16, color: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildExamples() {
    if (kanji.examples.isEmpty) return const Text("No examples listed", style: TextStyle(color: Colors.white24));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: kanji.examples.map((e) => Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              e.japanese,
              style: const TextStyle(fontSize: 18, color: Colors.white, height: 1.4),
            ),
            const SizedBox(height: 4),
            Text(
              e.translation,
              style: const TextStyle(fontSize: 15, color: Colors.white38, height: 1.4),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildStrokeOrderPlaceholder() {
    return Container(
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.gesture, color: Colors.white10, size: 40),
            SizedBox(height: 8),
            Text(
              "Animation coming soon",
              style: TextStyle(color: Colors.white24, fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
