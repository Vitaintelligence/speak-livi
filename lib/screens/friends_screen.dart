import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';

/// Screen 1: pick a friend from another city.
class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key, required this.onOpenChat});
  final VoidCallback onOpenChat;

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          const Text('LIVI.', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: 4)),
          const SizedBox(height: 20),
          Text.rich(TextSpan(style: Paper.display, children: [
            const TextSpan(text: 'Text a native friend in '),
            TextSpan(text: 'their language', style: Paper.accent),
          ])),
          const SizedBox(height: 8),
          const Text('Pick a friend and say hello. The sample chat is with Mateo.',
              style: TextStyle(fontSize: 15, color: Paper.soft)),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.66,
            children: [for (final f in friends) _FriendCard(f, f.name == 'Mateo' ? onOpenChat : null)],
          ),
        ],
      );
}

class _FriendCard extends StatelessWidget {
  const _FriendCard(this.friend, this.onTap);
  final Friend friend;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap ??
            () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('This showcase includes the chat with Mateo only.'))),
        child: Container(
          decoration: Paper.box(),
          clipBehavior: Clip.antiAlias,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(child: Image.asset(friend.image, fit: BoxFit.cover, alignment: Alignment.topCenter)),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(friend.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                Text('${friend.city} · ${friend.language}',
                    style: const TextStyle(fontSize: 12, color: Paper.action)),
                const SizedBox(height: 4),
                Text(friend.tagline,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12.5, color: Paper.soft)),
              ]),
            ),
          ]),
        ),
      );
}
