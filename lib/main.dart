import 'package:flutter/material.dart';

import 'screens/chat_screen.dart';
import 'screens/friends_screen.dart';
import 'screens/words_screen.dart';
import 'theme.dart';

void main() => runApp(const LiviShowcase());

class LiviShowcase extends StatelessWidget {
  const LiviShowcase({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'LIVI · Hackathon edition',
        debugShowCheckedModeBanner: false,
        theme: Paper.theme(),
        home: const Shell(),
      );
}

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  // `?screen=1` opens a given tab on the web, which keeps screenshots reproducible.
  int _tab = (int.tryParse(Uri.base.queryParameters['screen'] ?? '') ?? 0).clamp(0, 2);

  @override
  Widget build(BuildContext context) {
    final screens = [
      FriendsScreen(onOpenChat: () => setState(() => _tab = 1)),
      const ChatScreen(),
      const WordsScreen(),
    ];
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: SafeArea(child: screens[_tab]),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Paper.card,
        indicatorColor: const Color(0xFFF9DADA),
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.people_alt_outlined), label: 'Friends'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          NavigationDestination(icon: Icon(Icons.bookmark_border), label: 'Words'),
        ],
      ),
    );
  }
}
