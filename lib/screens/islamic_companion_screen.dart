// lib/screens/islamic_companion_screen.dart
import 'package:flutter/material.dart';

class IslamicCompanionScreen extends StatefulWidget {
  const IslamicCompanionScreen({Key? key}) : super(key: key);

  @override
  State<IslamicCompanionScreen> createState() => _IslamicCompanionScreenState();
}

class _IslamicCompanionScreenState extends State<IslamicCompanionScreen> {
  final List<_ChatMessage> _messages = const [
    _ChatMessage(
      fromUser: false,
      text:
          'Assalamualaikum wa rahmatullahi wa barakatuh! 🌟\n\n'
          'I am your Islamic companion. You can ask about prayers, '
          'daily worship, Islamic lifestyle, or how to use the BruMasjid app.',
    ),
  ];

  final TextEditingController _controller = TextEditingController();

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_ChatMessage(fromUser: true, text: text));
      _messages.add(const _ChatMessage(
        fromUser: false,
        text:
            'Terima kasih atas soalan. Untuk Version 1, ini hanya contoh '
            'chat offline. Di masa akan datang, chat ini boleh disambung '
            'kepada ustaz / AI yang sebenar, insyaAllah. 😊',
      ));
    });

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Islamic Companion'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  final msg = _messages[index];
                  final isUser = msg.fromUser;

                  return Align(
                    alignment:
                        isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 280),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isUser
                            ? theme.colorScheme.primary
                            : const Color(0xFF151821),
                        borderRadius: BorderRadius.circular(18).copyWith(
                          bottomLeft:
                              Radius.circular(isUser ? 18 : 4),
                          bottomRight:
                              Radius.circular(isUser ? 4 : 18),
                        ),
                      ),
                      child: Text(
                        msg.text,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemCount: _messages.length,
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      minLines: 1,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        hintText: 'Ask anything about Islam…',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send_rounded),
                    onPressed: _sendMessage,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatMessage {
  final bool fromUser;
  final String text;

  const _ChatMessage({
    required this.fromUser,
    required this.text,
  });
}
