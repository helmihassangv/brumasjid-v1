import 'package:flutter/material.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const bgColor = Color(0xFF050E0B);
    const cardColor = Color(0xFF101921);
    const purpleCard = Color(0xFF5B21B6);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: const Text('Islamic Services'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Islamic Companion',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'A friendly digital companion to help with basic questions about prayer times, '
              'mosque locations, and community activities.\n\n'
              'This is a demo screen for V1. In future versions, it can connect to '
              'a real ustaz/ustazah or a moderated AI assistant.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),

            // Simple chat demo
            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _chatBubble(
                    isUser: false,
                    text:
                        'Assalamualaikum, how can I help you today with your ibadah or mosque activities?',
                  ),
                  const SizedBox(height: 8),
                  _chatBubble(
                    isUser: true,
                    text: 'Waalaikumussalam, where is the nearest mosque to me?',
                  ),
                  const SizedBox(height: 8),
                  _chatBubble(
                    isUser: false,
                    text:
                        'For this demo, please use the “Mosques & Surau” page to browse the list of mosques.',
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Type your question (future feature)...',
                            hintStyle: const TextStyle(
                              color: Colors.white30,
                              fontSize: 13,
                            ),
                            filled: true,
                            fillColor: const Color(0xFF0B141D),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                          ),
                          enabled: false, // V1 demo only
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: null,
                        icon: const Icon(
                          Icons.send,
                          color: Colors.white24,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              '3rd-Party Islamic Services',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'This section is reserved for external Islamic services such as:\n'
              '• Classes and halaqah\n'
              '• Nikah / wedding services\n'
              '• Funeral management (pengurusan jenazah)\n'
              '• Charity/NGO activities\n\n'
              'In Version 2, service providers can register through this app and display their details here.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),

            // Purple CTA card
            Container(
              decoration: BoxDecoration(
                color: purpleCard,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Offer Islamic Services?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'If you provide Islamic services (classes, nikah, funeral, charity, etc.) and '
                    'would like to be listed in BruMasjid, please email:',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 8),
                  SelectableText(
                    'brumasjid.services@example.com',
                    style: TextStyle(
                      color: Colors.yellowAccent,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chatBubble({required bool isUser, required String text}) {
    final bg = isUser ? const Color(0xFF16A34A) : const Color(0xFF0B141D);
    final align = isUser ? Alignment.centerRight : Alignment.centerLeft;
    final radius = isUser
        ? const BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
            bottomLeft: Radius.circular(18),
          )
        : const BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
            bottomRight: Radius.circular(18),
          );

    return Align(
      alignment: align,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: radius,
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
