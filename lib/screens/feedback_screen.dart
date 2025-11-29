import 'package:flutter/material.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  // App colours (roughly matching your dark / green theme)
  static const Color _bgDark = Color(0xFF050B10);
  static const Color _cardDark = Color(0xFF101821);
  static const Color _primaryGreen = Color(0xFF00C48C);
  static const Color _accentPurple = Color(0xFF7F5AF0);
  static const Color _textSoft = Color(0xFF9BA7B8);

  int _rating = 0; // 1–5 stars
  int _selectedEmojiIndex = -1; // 0–4
  bool _submittedOnce = false;

  final TextEditingController _commentController = TextEditingController();

  final List<String> _emojiLabels = ['😡', '😕', '😐', '🙂', '😄'];
  final List<String> _emojiText = [
    'Very unhappy',
    'Not great',
    'Okay',
    'Good',
    'Excellent'
  ];

  int get _earnedXp {
    if (_rating == 0 && _selectedEmojiIndex == -1) return 0;
    // Simple XP formula for demo
    final base = (_rating.clamp(0, 5)) * 5;
    final moodBonus = _selectedEmojiIndex >= 0 ? (_selectedEmojiIndex + 1) * 2 : 0;
    return base + moodBonus;
  }

  String get _badgeName {
    if (_earnedXp >= 40) return 'Community Champion';
    if (_earnedXp >= 25) return 'Masjid Supporter';
    if (_earnedXp >= 10) return 'Kind Reviewer';
    if (_earnedXp > 0) return 'First Feedback';
    return 'No Badge Yet';
  }

  Color get _badgeColor {
    if (_earnedXp >= 40) {
      return const Color(0xFFFFD700); // gold
    } else if (_earnedXp >= 25) {
      return const Color(0xFF4FC3F7); // light blue
    } else if (_earnedXp >= 10) {
      return const Color(0xFF81C784); // light green
    } else if (_earnedXp > 0) {
      return const Color(0xFFB39DDB); // light purple
    }
    return _cardDark;
  }

  void _setRating(int value) {
    setState(() {
      _rating = value;
    });
  }

  void _setEmoji(int index) {
    setState(() {
      _selectedEmojiIndex = index;
    });
  }

  void _submitFeedback() {
    final comment = _commentController.text.trim();

    if (_rating == 0 && _selectedEmojiIndex == -1 && comment.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please give at least a rating, mood, or comment.'),
        ),
      );
      return;
    }

    setState(() {
      _submittedOnce = true;
    });

    showDialog<void>(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: _cardDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.emoji_events,
                  size: 48,
                  color: _badgeColor,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Jazakallahu khayran!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'You earned $_earnedXp XP',
                  style: const TextStyle(
                    fontSize: 16,
                    color: _primaryGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _badgeColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _badgeName,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'In the future, these points can unlock real rewards from mosques, sponsors and community partners, in shaa Allah.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryGreen,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      'Close',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      appBar: AppBar(
        backgroundColor: _bgDark,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Feedback & Rewards',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeaderCard(),
              const SizedBox(height: 16),
              _buildRatingCard(),
              const SizedBox(height: 16),
              _buildEmojiCard(),
              const SizedBox(height: 16),
              _buildCommentCard(),
              const SizedBox(height: 16),
              _buildXpPreviewCard(),
              const SizedBox(height: 20),
              _buildSubmitButton(),
              const SizedBox(height: 8),
              _buildSmallNote(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF1B2836),
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How was your BruMasjid experience?',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Your feedback helps us improve prayer times, events and services for everyone in Brunei.',
            style: TextStyle(
              color: _textSoft,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Rate BruMasjid'),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(5, (index) {
              final starIndex = index + 1;
              final isActive = _rating >= starIndex;
              return IconButton(
                onPressed: () => _setRating(starIndex),
                icon: Icon(
                  isActive ? Icons.star : Icons.star_border_rounded,
                  size: 32,
                  color: isActive ? _primaryGreen : _textSoft,
                ),
              );
            }),
          ),
          const SizedBox(height: 4),
          Text(
            _rating == 0
                ? 'Tap a star to rate your experience.'
                : 'You rated us $_rating / 5.',
            style: const TextStyle(
              color: _textSoft,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmojiCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('How do you feel about BruMasjid?'),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(_emojiLabels.length, (index) {
              final selected = _selectedEmojiIndex == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () => _setEmoji(index),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 4,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? _primaryGreen.withValues(alpha: 0.16)
                              : const Color(0xFF0B141F),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: selected ? _primaryGreen : _cardDark,
                            width: 1.4,
                          ),
                        ),
                        child: Text(
                          _emojiLabels[index],
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _emojiText[index],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10,
                          color: selected ? Colors.white : _textSoft,
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Tell us more (optional)'),
          const SizedBox(height: 8),
          TextField(
            controller: _commentController,
            maxLines: 4,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText:
                  'Example: Prayer times are accurate, I love the events list, UI is clear, etc.',
              hintStyle: const TextStyle(
                color: _textSoft,
                fontSize: 13,
              ),
              filled: true,
              fillColor: const Color(0xFF0B141F),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: Color(0xFF1B2836),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: _primaryGreen,
                  width: 1.6,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildXpPreviewCard() {
    final xp = _earnedXp;
    final progress = (xp / 50).clamp(0.0, 1.0); // 0–50 XP bar for demo

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF1B2836),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Gamified rewards preview'),
          const SizedBox(height: 8),
          Text(
            xp == 0
                ? 'Rate, choose a mood or add a comment to see your XP and badge.'
                : 'If this were live, you would now have $_earnedXp XP and the “$_badgeName” badge.',
            style: const TextStyle(
              color: _textSoft,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: SizedBox(
              height: 10,
              child: Stack(
                children: [
                  Container(
                    color: const Color(0xFF0B141F),
                  ),
                  FractionallySizedBox(
                    widthFactor: progress,
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            _primaryGreen,
                            _accentPurple,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'XP: $xp / 50',
                style: const TextStyle(
                  color: _textSoft,
                  fontSize: 11,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _badgeColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _badgeName,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: (_earnedXp > 0) ? Colors.black : _textSoft,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.send_rounded, size: 18),
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryGreen,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: _submitFeedback,
        label: Text(
          _submittedOnce ? 'Update feedback' : 'Submit feedback',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildSmallNote() {
    return const Text(
      'V1 demo only – XP and badges are local and reset when you close the app. '
      'Future versions can connect to real rewards, sponsors and mosque programs.',
      style: TextStyle(
        color: _textSoft,
        fontSize: 11,
      ),
    );
  }

  static Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
