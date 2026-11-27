import 'package:flutter/material.dart';
import 'package:manarat/core/db/app_database.dart';
import 'package:manarat/core/theme/app_colors.dart';
import 'package:manarat/features/quran/quran_repository.dart';
import 'package:manarat/features/quran/quran_seed.dart';
import 'package:manarat/l10n/app_localizations.dart';

class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  late final AppDatabase _db;
  late final QuranRepository _repo;
  Surah? _surah;
  List<Ayah> _ayahs = [];
  List<Translation> _translations = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _db = AppDatabase();
    _repo = QuranRepository(_db);
    _loadData();
  }

  Future<void> _loadData() async {
    await seedAlFatiha(_repo);

    final surah = await _repo.getSurah(1);
    final ayahs = await _repo.getAyahsForSurah(1);

    final translations = <Translation>[];
    for (final ayah in ayahs) {
      final t = await _repo.getTranslationsForAyah(ayah.id, 'fr');
      translations.addAll(t);
    }

    if (mounted) {
      setState(() {
        _surah = surah;
        _ayahs = ayahs;
        _translations = translations;
        _loading = false;
      });
    }
  }

  @override
  void dispose() {
    _db.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final theme = Theme.of(context);
    final manaraColors = theme.extension<ManaraColors>()!;

    if (_loading) {
      return Scaffold(
        appBar: AppBar(title: Text(s.navQuran)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_surah?.nameSimple ?? s.navQuran),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 16),
            child: Text(
              _surah?.nameArabic ?? '',
              style: theme.textTheme.titleLarge?.copyWith(
                fontFamily: 'Amiri',
              ),
            ),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        itemCount: _ayahs.length,
        separatorBuilder: (_, _) => Divider(
          height: 32,
          color: theme.dividerColor,
        ),
        itemBuilder: (context, index) {
          final ayah = _ayahs[index];
          final translation = _translations.firstWhere(
            (t) => t.ayahId == ayah.id,
            orElse: () => _translations.first,
          );

          return _AyahCard(
            ayah: ayah,
            translation: translation,
            manaraColors: manaraColors,
            theme: theme,
          );
        },
      ),
    );
  }
}

class _AyahCard extends StatelessWidget {
  const _AyahCard({
    required this.ayah,
    required this.translation,
    required this.manaraColors,
    required this.theme,
  });

  final Ayah ayah;
  final Translation translation;
  final ManaraColors manaraColors;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: manaraColors.gold.withAlpha(30),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '${ayah.numberInSurah}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: manaraColors.gold,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const Spacer(),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          ayah.textUthmani,
          textAlign: TextAlign.right,
          textDirection: TextDirection.rtl,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontFamily: 'Amiri',
            height: 2.0,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          translation.content,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: manaraColors.textSecondary,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}
