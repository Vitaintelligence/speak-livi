import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';

class _Line {
  const _Line(this.text, this.translation, {this.mine = false});
  final String text, translation;
  final bool mine;
}

const _opening = [
  _Line('¡Qué bueno verte! Hoy hace sol en Madrid.', 'So good to see you! It is sunny in Madrid today.'),
  _Line('¿Qué haces en tu tiempo libre?', 'What do you do in your free time?'),
];

const _replies = {
  'Me gusta leer.': _Line('¡Genial! ¿Qué libro lees ahora?', 'Great! What book are you reading now?'),
  'Me gusta viajar.': _Line('¡A mí también! ¿Adónde quieres ir?', 'Me too! Where do you want to go?'),
};

/// Screen 2: a chat where every underlined word can be tapped and saved.
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _lines = [..._opening];
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _send(String text) {
    setState(() => _lines
      ..add(_Line(text, '', mine: true))
      ..add(_replies[text]!));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(_scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      }
    });
  }

  void _showWord(Word word) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Paper.night,
      builder: (sheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(word.text,
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
            Text(word.meaning, style: const TextStyle(color: Color(0xFFFFD6D2), fontSize: 19)),
            Text(word.kind.toUpperCase(),
                style: const TextStyle(color: Color(0xFFA9A5B0), fontSize: 12, letterSpacing: 1)),
            const SizedBox(height: 18),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: Paper.action, minimumSize: const Size.fromHeight(52)),
              icon: const Icon(Icons.bookmark_add_outlined),
              label: Text(savedWords.contains(word) ? 'Saved' : 'Save word'),
              onPressed: () {
                if (!savedWords.contains(word)) savedWords.add(word);
                Navigator.pop(sheet);
              },
            ),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
          child: Row(children: [
            CircleAvatar(radius: 28, backgroundImage: AssetImage(friends.first.image)),
            const SizedBox(width: 14),
            const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Mateo', style: Paper.hand),
              Text('Madrid · Spanish', style: TextStyle(color: Paper.soft)),
            ]),
          ]),
        ),
        const Divider(color: Paper.line, height: 1),
        Expanded(
          child: ListView(controller: _scroll, padding: const EdgeInsets.all(16), children: [
            for (final line in _lines) _bubble(line),
            const SizedBox(height: 4),
            const _LearnThis(),
          ]),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
          child: Row(children: [
            for (final reply in _replies.keys)
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: ActionChip(
                  label: Text(reply),
                  backgroundColor: Paper.card,
                  shape: const StadiumBorder(side: BorderSide(color: Paper.line)),
                  onPressed: () => _send(reply),
                ),
              ),
          ]),
        ),
      ]);

  Widget _bubble(_Line line) => Align(
        alignment: line.mine ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 320),
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: Paper.box(color: line.mine ? const Color(0xFFF9DADA) : Paper.card),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Wrap(spacing: 5, runSpacing: 6, children: [for (final raw in line.text.split(' ')) _word(raw)]),
            if (line.translation.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(line.translation,
                  style: const TextStyle(fontStyle: FontStyle.italic, color: Paper.soft, fontSize: 13.5)),
            ],
          ]),
        ),
      );

  Widget _word(String raw) {
    final entry = dictionary[raw.toLowerCase().replaceAll(RegExp(r'[¡!¿?.,]'), '')];
    final text = Text(raw,
        style: TextStyle(
          fontSize: 17,
          color: entry == null ? Paper.ink : Paper.action,
          decoration: entry == null ? null : TextDecoration.underline,
          decorationColor: Paper.coral,
        ));
    return entry == null
        ? text
        : Semantics(button: true, child: InkWell(onTap: () => _showWord(entry), child: text));
  }
}

class _LearnThis extends StatelessWidget {
  const _LearnThis();

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: Paper.box(color: Paper.note),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Row(children: [
            Icon(Icons.auto_awesome, size: 16, color: Color(0xFF9A5A00)),
            SizedBox(width: 6),
            Text('Learn this', style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF9A5A00))),
          ]),
          const SizedBox(height: 6),
          Text('en tu tiempo libre', style: Paper.accent.copyWith(color: Paper.ink, fontSize: 22)),
          const Text('"in your free time"', style: TextStyle(color: Paper.soft)),
        ]),
      );
}
