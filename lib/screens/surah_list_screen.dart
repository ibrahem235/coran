import 'package:flutter/material.dart';

import '../data/surah_data.dart';
import '../models/surah.dart';
import '../services/preferences_service.dart';
import '../widgets/surah_tile.dart';
import 'player_screen.dart';

class SurahListScreen extends StatefulWidget {
  const SurahListScreen({super.key});

  @override
  State<SurahListScreen> createState() => _SurahListScreenState();
}

class _SurahListScreenState extends State<SurahListScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Surah> _filtered(List<Surah> source) {
    if (_query.trim().isEmpty) return source;
    final q = _query.trim().toLowerCase();
    return source.where((s) {
      return s.nameFrench.toLowerCase().contains(q) ||
          s.number.toString() == q ||
          s.nameArabic.contains(_query.trim());
    }).toList();
  }

  void _openSurah(Surah surah) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PlayerScreen(surah: surah)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favoriteNumbers = PreferencesService.instance.getFavorites();
    final favoriteSurahs = surahList.where((s) => favoriteNumbers.contains(s.number)).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Les sourates'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'Toutes (114)'),
            Tab(text: 'Favoris'),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'Rechercher une sourate (nom ou numéro)...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildList(_filtered(surahList)),
                favoriteSurahs.isEmpty
                    ? _buildEmptyFavorites()
                    : _buildList(_filtered(favoriteSurahs)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(List<Surah> items) {
    if (items.isEmpty) {
      return const Center(child: Text('Aucune sourate trouvée.'));
    }
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final surah = items[index];
        return SurahTile(surah: surah, onTap: () => _openSurah(surah));
      },
    );
  }

  Widget _buildEmptyFavorites() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.favorite_border, size: 48, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              "Aucune sourate favorite pour l'instant.\nAppuie sur le cœur d'une sourate pour l'ajouter ici.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
