// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'mosques_screen.dart';
import 'events_screen.dart';
import 'qibla_screen.dart';
import 'services_screen.dart';
import 'notifications_screen.dart';
import 'admin_login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ----- SIMPLE APP STATE -----
  bool isDarkMode = true;
  bool isBM = false; // false = English, true = BM
  String selectedDistrict = 'Brunei-Muara';
  int currentQuranIndex = 0;

  // Base prayer times for Brunei-Muara (24h format, no offsets yet)
  final List<String> prayerOrder = const [
    'Imsak',
    'Subuh',
    'Syuruk',
    'Dhuha',
    'Zohor',
    'Asar',
    'Maghrib',
    'Isyak',
  ];

  final Map<String, String> basePrayerTimes = const {
    'Imsak': '04:36',
    'Subuh': '04:46',
    'Syuruk': '06:06',
    'Dhuha': '06:29',
    'Zohor': '12:05',
    'Asar': '15:26',
    'Maghrib': '18:02',
    'Isyak': '19:13',
  };

  // District offsets in minutes
  final Map<String, int> districtOffsets = const {
    'Brunei-Muara': 0,
    'Tutong': 2,
    'Belait': 3,
    'Temburong': 0,
  };

  // Simple list of Quran reminders (EN + BM)
  final List<Map<String, String>> quranReminders = const [
    {
      'ar': 'فَاذْكُرُونِي أَذْكُرْكُمْ',
      'en': '“So remember Me; I will remember you.” (Al-Baqarah 2:152)',
      'bm': '“Maka ingatlah Aku, nescaya Aku akan mengingat kamu.” (Al-Baqarah 2:152)',
    },
    {
      'ar': 'إِنَّ مَعَ الْعُسْرِ يُسْرًا',
      'en': '“Indeed, with hardship [will be] ease.” (Ash-Sharh 94:6)',
      'bm': '“Sesungguhnya bersama kesukaran itu ada kemudahan.” (Ash-Sharh 94:6)',
    },
    {
      'ar': 'إِنَّ اللَّهَ مَعَ الصَّابِرِينَ',
      'en': '“Indeed, Allah is with the patient.” (Al-Baqarah 2:153)',
      'bm': '“Sesungguhnya Allah bersama orang-orang yang sabar.” (Al-Baqarah 2:153)',
    },
  ];

  // ----- HELPERS -----

  /// Returns adjusted prayer times for the selected district
  Map<String, String> getAdjustedTimes() {
    final offsetMinutes = districtOffsets[selectedDistrict] ?? 0;
    final Map<String, String> adjusted = {};
    final now = DateTime.now();

    for (final key in prayerOrder) {
      final value = basePrayerTimes[key]!;
      final parts = value.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);

      final dt = DateTime(
        now.year,
        now.month,
        now.day,
        hour,
        minute + offsetMinutes,
      );

      final two = (int x) => x.toString().padLeft(2, '0');
      adjusted[key] = '${two(dt.hour)}:${two(dt.minute)}';
    }
    return adjusted;
  }

  /// Which prayer is next, based on current time and adjusted times
  String? getNextPrayerName() {
    final adjusted = getAdjustedTimes();
    final now = DateTime.now();

    DateTime? firstTomorrow;
    String? firstTomorrowName;

    for (final name in prayerOrder) {
      final value = adjusted[name]!;
      final parts = value.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);

      final todayTime =
          DateTime(now.year, now.month, now.day, hour, minute);

      if (todayTime.isAfter(now)) {
        return name;
      }

      // keep first prayer for tomorrow in case all for today are passed
      firstTomorrow ??=
          DateTime(now.year, now.month, now.day + 1, hour, minute);
      firstTomorrowName ??= name;
    }

    return firstTomorrowName;
  }

  Map<String, String> get currentTextsEN => {
        'welcomeTitle': 'Welcome to BruMasjid',
        'welcomeSubtitle': 'Connecting hearts,\nstrengthening faith',
        'findMosque': 'Find a Mosque',
        'showQibla': 'Show Qibla Compass',
        'quickAccess': 'Quick Access',
        'mosques': 'Mosques & Suraus',
        'events': 'Events',
        'qibla': 'Qibla',
        'services': 'Services',
        'prayerTimes': 'Prayer Times',
        'today': 'Today',
        'districtLabel': 'District',
        'quranReminder': 'Daily Quran Reminder',
        'timeAdjust':
            'Prayer times for Belait are +3 minutes, Tutong +2 minutes from Brunei-Muara times.',
      };

  Map<String, String> get currentTextsBM => {
        'welcomeTitle': 'Selamat datang ke BruMasjid',
        'welcomeSubtitle': 'Menghubungkan hati,\nmengukuhkan iman',
        'findMosque': 'Cari Masjid',
        'showQibla': 'Tunjuk Kompas Kiblat',
        'quickAccess': 'Akses Pantas',
        'mosques': 'Masjid & Surau',
        'events': 'Acara',
        'qibla': 'Kiblat',
        'services': 'Perkhidmatan',
        'prayerTimes': 'Waktu Sembahyang',
        'today': 'Hari ini',
        'districtLabel': 'Daerah',
        'quranReminder': 'Peringatan Harian al-Quran',
        'timeAdjust':
            'Waktu solat bagi Belait +3 minit, Tutong +2 minit dari masa Brunei-Muara.',
      };

  Map<String, String> get t => isBM ? currentTextsBM : currentTextsEN;

  void _cycleQuranReminder() {
    setState(() {
      currentQuranIndex =
          (currentQuranIndex + 1) % quranReminders.length;
    });
  }

  // ----- BUILD -----

  @override
  Widget build(BuildContext context) {
    final adjustedTimes = getAdjustedTimes();
    final nextPrayer = getNextPrayerName();

    final Color bgColor =
        isDarkMode ? const Color(0xFF020715) : Colors.grey.shade50;
    final Color cardColor = isDarkMode
        ? const Color(0xFF071524)
        : Colors.white;
    final Color textPrimary =
        isDarkMode ? Colors.white : Colors.black87;
    final Color textSecondary =
        isDarkMode ? Colors.white70 : Colors.black54;

    final theme = Theme.of(context);

    final reminder = quranReminders[currentQuranIndex];

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // ----- TOP BAR -----
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  // BM / EN toggle
                  Container(
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _langChip('EN', !isBM),
                        _langChip('BM', isBM),
                      ],
                    ),
                  ),
                  const Spacer(),
                  // Dark mode toggle
                  IconButton(
                    tooltip: isDarkMode ? 'Light mode' : 'Dark mode',
                    onPressed: () {
                      setState(() {
                        isDarkMode = !isDarkMode;
                      });
                    },
                    icon: Icon(
                      isDarkMode ? Icons.light_mode : Icons.dark_mode,
                      color: textPrimary,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Notifications',
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const NotificationsScreen(),
                        ),
                      );
                    },
                    icon: Icon(Icons.notifications_none, color: textPrimary),
                  ),
                  IconButton(
                    tooltip: 'Admin',
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const AdminLoginScreen(),
                        ),
                      );
                    },
                    icon: Icon(Icons.shield_outlined, color: textPrimary),
                  ),
                ],
              ),
            ),

            // ----- MAIN CONTENT SCROLL -----
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildHero(cardColor, textPrimary, textSecondary),
                    const SizedBox(height: 16),
                    _buildQuickAccessRow(cardColor, textPrimary, context),
                    const SizedBox(height: 16),
                    _buildTimeAdjustCard(
                        cardColor, textPrimary, textSecondary),
                    const SizedBox(height: 16),
                    _buildPrayerTimesCard(
                      cardColor: cardColor,
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                      adjustedTimes: adjustedTimes,
                      nextPrayer: nextPrayer,
                    ),
                    const SizedBox(height: 16),
                    _buildQuranReminderCard(
                      cardColor: cardColor,
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                      theme: theme,
                      reminder: reminder,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ----- WIDGET BUILDERS -----

  Widget _langChip(String label, bool active) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isBM = (label == 'BM');
        });
      },
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: active
              ? const Color(0xFF10B981)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: active ? Colors.white : Colors.grey,
          ),
        ),
      ),
    );
  }

  Widget _buildHero(
      Color cardColor, Color textPrimary, Color textSecondary) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
        gradient: isDarkMode
            ? const LinearGradient(
                colors: [
                  Color(0xFF065F46),
                  Color(0xFF022C22),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : const LinearGradient(
                colors: [
                  Color(0xFFBBF7D0),
                  Color(0xFFDCFCE7),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t['welcomeTitle']!,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            t['welcomeSubtitle']!,
            style: TextStyle(
              fontSize: 14,
              height: 1.4,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const MosquesScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.location_on_outlined),
                  label: Text(
                    t['findMosque']!,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF065F46),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const QiblaScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.explore_outlined),
                  label: Text(
                    t['showQibla']!,
                    textAlign: TextAlign.center,
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side:
                        BorderSide(color: Colors.white.withValues(alpha: 0.7)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessRow(
      Color cardColor, Color textPrimary, BuildContext context) {
    Widget card(
        {required IconData icon,
        required String label,
        required VoidCallback onTap}) {
      return Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding:
                const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 22, color: textPrimary),
                const SizedBox(height: 8),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t['quickAccess']!,
          style: TextStyle(
            color: textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            card(
              icon: Icons.account_balance_outlined,
              label: t['mosques']!,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const MosquesScreen(),
                  ),
                );
              },
            ),
            card(
              icon: Icons.event_note_outlined,
              label: t['events']!,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const EventsScreen(),
                  ),
                );
              },
            ),
            card(
              icon: Icons.explore_outlined,
              label: t['qibla']!,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const QiblaScreen(),
                  ),
                );
              },
            ),
            card(
              icon: Icons.handshake_outlined,
              label: t['services']!,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const ServicesScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimeAdjustCard(
      Color cardColor, Color textPrimary, Color textSecondary) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF59E0B).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.star,
              size: 18,
              color: Color(0xFFF59E0B),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              t['timeAdjust']!,
              style: TextStyle(
                fontSize: 12,
                height: 1.4,
                color: textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerTimesCard({
    required Color cardColor,
    required Color textPrimary,
    required Color textSecondary,
    required Map<String, String> adjustedTimes,
    required String? nextPrayer,
  }) {
    final now = DateTime.now();
    final todayStr = '${now.day.toString().padLeft(2, '0')} '
        '${_monthName(now.month)} ${now.year}';

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // header row
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t['prayerTimes']!,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    todayStr,
                    style: TextStyle(
                      fontSize: 11,
                      color: textSecondary,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // district dropdown
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: Colors.green.withValues(alpha: 0.3),
                  ),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedDistrict,
                    borderRadius: BorderRadius.circular(16),
                    icon: Icon(Icons.keyboard_arrow_down,
                        color: textPrimary),
                    items: districtOffsets.keys
                        .map(
                          (d) => DropdownMenuItem<String>(
                            value: d,
                            child: Text(
                              d,
                              style: TextStyle(
                                fontSize: 12,
                                color: textPrimary,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() {
                        selectedDistrict = v;
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // grid
          GridView.builder(
            itemCount: prayerOrder.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 1.6,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemBuilder: (context, index) {
              final name = prayerOrder[index];
              final timeStr = adjustedTimes[name] ?? '--:--';
              final bool isNext = name == nextPrayer;

              return Container(
                decoration: BoxDecoration(
                  color: isNext
                      ? const Color(0xFF10B981)
                      : cardColor,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isNext
                        ? const Color(0xFF10B981)
                        : Colors.white.withValues(alpha: 0.05),
                  ),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name.toUpperCase(),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: isNext ? Colors.white : textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      timeStr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: isNext ? Colors.white : textPrimary,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuranReminderCard({
    required Color cardColor,
    required Color textPrimary,
    required Color textSecondary,
    required ThemeData theme,
    required Map<String, String> reminder,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                t['quranReminder']!,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: textPrimary,
                ),
              ),
              const Spacer(),
              IconButton(
                tooltip: 'Next verse',
                onPressed: _cycleQuranReminder,
                icon: Icon(
                  Icons.refresh,
                  size: 20,
                  color: textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Arabic text
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              reminder['ar'] ?? '',
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 18,
                height: 1.6,
                color: const Color(0xFF22C55E),
                fontFamily: theme.textTheme.titleLarge?.fontFamily,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            isBM ? (reminder['bm'] ?? '') : (reminder['en'] ?? ''),
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  String _monthName(int m) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[m - 1];
  }
}
