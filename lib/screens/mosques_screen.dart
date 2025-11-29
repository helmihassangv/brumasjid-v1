import 'package:flutter/material.dart';

class MosquesScreen extends StatefulWidget {
  const MosquesScreen({super.key});

  @override
  State<MosquesScreen> createState() => _MosquesScreenState();
}

class _MosquesScreenState extends State<MosquesScreen> {
  final List<Mosque> _allMosques = demoMosques;
  final TextEditingController _searchController = TextEditingController();
  String _selectedDistrict = 'All Districts';

  List<String> get _districts {
    final set = <String>{};
    for (final m in _allMosques) {
      set.add(m.district);
    }
    final list = set.toList()..sort();
    list.insert(0, 'All Districts');
    return list;
  }

  List<Mosque> get _filteredMosques {
    final query = _searchController.text.toLowerCase();
    return _allMosques.where((m) {
      final matchesSearch = query.isEmpty ||
          m.name.toLowerCase().contains(query) ||
          m.location.toLowerCase().contains(query);
      final matchesDistrict =
          _selectedDistrict == 'All Districts' || m.district == _selectedDistrict;
      return matchesSearch && matchesDistrict;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mosques = _filteredMosques;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mosques & Surau Directory'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search by mosque name or mukim',
                filled: true,
                fillColor: const Color(0xFF121212),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF121212),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: DropdownButton<String>(
                      value: _selectedDistrict,
                      isExpanded: true,
                      dropdownColor: const Color(0xFF121212),
                      underline: const SizedBox(),
                      items: _districts
                          .map((d) =>
                              DropdownMenuItem(value: d, child: Text(d)))
                          .toList(),
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() => _selectedDistrict = value);
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '${mosques.length} mosques found',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: mosques.length,
                itemBuilder: (context, index) {
                  final m = mosques[index];
                  return _buildMosqueCard(m);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMosqueCard(Mosque m) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            m.name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            m.location,
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 4),
          Text(
            'Imam: ${m.imam}',
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              _buildPill(m.district, const Color(0xFF8E44AD)),
              _buildPill(
                '${m.facilitiesCount} facilities',
                const Color(0xFF16A085),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPill(String text, Color color) {
    // Convert new double channels (0–1) to ints (0–255)
    final int alpha = (0.2 * 255).round();
    final int red = (color.r * 255).round();
    final int green = (color.g * 255).round();
    final int blue = (color.b * 255).round();

    final Color bgColor = Color.fromARGB(alpha, red, green, blue);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 11),
      ),
    );
  }
}

// ===== MODEL + DEMO DATA =====

class Mosque {
  final String name;
  final String location;
  final String district;
  final String imam;
  final int facilitiesCount;

  Mosque({
    required this.name,
    required this.location,
    required this.district,
    required this.imam,
    required this.facilitiesCount,
  });
}

final demoMosques = <Mosque>[
  Mosque(
    name: "Masjid Jame' Asr Hassanil Bolkiah",
    location: 'Kota Batu, Brunei-Muara',
    district: 'Brunei-Muara',
    imam: 'Pehin Suhaili',
    facilitiesCount: 10,
  ),
  Mosque(
    name: 'Masjid Lambak Kanan',
    location: 'Pengkalan Batu, Brunei-Muara',
    district: 'Brunei-Muara',
    imam: 'Imam Julazni',
    facilitiesCount: 8,
  ),
  Mosque(
    name: 'Masjid Madang',
    location: 'Berkas A, Brunei-Muara',
    district: 'Brunei-Muara',
    imam: 'Ustaz Haji Z',
    facilitiesCount: 8,
  ),
];
