import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';

/// Screen 3: flip through saved words.
class WordsScreen extends StatefulWidget {
  const WordsScreen({super.key});

  @override
  State<WordsScreen> createState() => _WordsScreenState();
}

class _WordsScreenState extends State<WordsScreen> {
  int _index = 0;
  bool _revealed = false;

  void _next() => setState(() {
        _index = (_index + 1) % savedWords.length;
        _revealed = false;
      });

  @override
  Widget build(BuildContext context) {
    final word = savedWords[_index % savedWords.length];
    return ListView(padding: const EdgeInsets.all(20), children: [
      Text.rich(TextSpan(style: Paper.display, children: [
        const TextSpan(text: 'Saved '),
        TextSpan(text: 'words', style: Paper.accent),
      ])),
      const SizedBox(height: 6),
      Text('${_index % savedWords.length + 1} / ${savedWords.length}', style: const TextStyle(color: Paper.soft)),
      const SizedBox(height: 12),
      GestureDetector(
        onTap: () => setState(() => _revealed = !_revealed),
        child: Container(
          height: 240,
          padding: const EdgeInsets.all(20),
          decoration: Paper.box(radius: 28),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(word.text, style: const TextStyle(fontSize: 38, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            if (_revealed) ...[
              Text(word.meaning, style: const TextStyle(fontSize: 20, color: Paper.action)),
              const SizedBox(height: 8),
              Text(word.example, textAlign: TextAlign.center, style: const TextStyle(color: Paper.soft)),
            ] else
              const Text('Tap to reveal', style: TextStyle(color: Paper.soft)),
          ]),
        ),
      ),
      const SizedBox(height: 14),
      Row(children: [
        Expanded(
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(foregroundColor: Paper.ink, minimumSize: const Size.fromHeight(52)),
            onPressed: _next,
            child: const Text('Again'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Paper.ink, minimumSize: const Size.fromHeight(52)),
            onPressed: _next,
            child: const Text('Got it'),
          ),
        ),
      ]),
      const SizedBox(height: 28),
      Image.asset('assets/rin_still.png', height: 170, semanticLabel: 'Rin, the LIVI mascot'),
    ]);
  }
}
