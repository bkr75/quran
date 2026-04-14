import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:quran/constans.dart';
import 'package:quran/cubit/quran_cubit.dart';
import 'package:quran/cubit/quran_state.dart';
import 'package:quran/models/surah.dart';
import 'package:quran/screens/screen_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SurahDec extends StatefulWidget {
  const SurahDec({super.key});

  @override
  State<SurahDec> createState() => _SurahDecState();
}

class _SurahDecState extends State<SurahDec> {
  final TextEditingController searchCtrl = TextEditingController();
  String surahSearch = '';

  void openSurah(Surah surah) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SurahsPage(surah: surah)),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuranCubit>().loadSurahs();
    });
  }

  String removeDiacritics(String text) {
    return text.replaceAll(RegExp(r'[\u064B-\u0652]'), '');
  }

  Widget surahsList(QuranState state, Color textColor, Color mutedColor) {
    final String query = removeDiacritics(surahSearch);

    final list = state.surahs.where((s) {
      final arabicName = removeDiacritics(s.name);
      final englishName = s.englishName.toLowerCase();
      final englishQuery = surahSearch.toLowerCase().trim();
      return arabicName.contains(query) || englishName.contains(englishQuery);
    }).toList();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return SurahTail(
          onTap: () async {
            final surah = list[index];
            await context.read<QuranCubit>().loadSurahAyah(surah);
            if (!mounted) return;
            openSurah(surah);
          },
          surah: list[index],
          isDark: state.isDark,
          mutedColor: mutedColor,
          textColor: textColor,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // BlocBuilder بدلاً من context.watch<QuranProvider>()
    return BlocBuilder<QuranCubit, QuranState>(
      builder: (context, state) {
        final isDark = state.isDark;
        final bg = isDark ? AppTheme.dark1 : AppTheme.light1;
        final textColor = isDark ? AppTheme.textDark : AppTheme.kTextColor;
        final mutedColor = isDark
            ? AppTheme.textMutedDark
            : AppTheme.kMutedLight;

        if (state.loadingSurahs) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: bg,
              title: Center(
                child: Text('Quran', style: TextStyle(color: AppTheme.kGold)),
              ),
            ),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state.error != null) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: bg,
              title: Center(
                child: Text('Quran', style: TextStyle(color: AppTheme.kGold)),
              ),
            ),
            body: Center(child: Text(state.error!)),
          );
        }

        return Directionality(
          textDirection: TextDirection.rtl,
          child: SafeArea(
            child: Scaffold(
              appBar: AppBar(
                backgroundColor: bg,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Quran', style: TextStyle(color: AppTheme.kGold)),
                    IconButton(
                      onPressed: () => context.read<QuranCubit>().toggleTheme(),
                      icon: Icon(
                        isDark
                            ? Icons.light_mode_outlined
                            : Icons.dark_mode_outlined,
                        color: AppTheme.kGold,
                      ),
                    ),
                  ],
                ),
              ),
              body: Column(
                children: [
                  TextField(
                    controller: searchCtrl,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(color: textColor, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'ابحث عن السوره........',
                      hintTextDirection: TextDirection.rtl,
                      hintStyle: TextStyle(color: mutedColor, fontSize: 13),
                      prefixIcon: Icon(
                        Icons.search,
                        color: mutedColor,
                        size: 20,
                      ),
                      filled: true,
                      fillColor: isDark ? AppTheme.dark3 : AppTheme.light1,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: AppTheme.kGold.withOpacity(0.2),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: AppTheme.kGold.withOpacity(0.2),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: AppTheme.kGold.withOpacity(0.2),
                        ),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        surahSearch = value;
                      });
                    },
                  ),
                  Expanded(child: surahsList(state, textColor, mutedColor)),
                  ElevatedButton(
                    onPressed: () {
                      FirebaseCrashlytics.instance.crash();
                    },
                    child: Text("Crash Test"),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class SurahTail extends StatelessWidget {
  const SurahTail({
    super.key,
    required this.onTap,
    required this.surah,
    required this.isDark,
    required this.mutedColor,
    required this.textColor,
  });
  final VoidCallback onTap;
  final Surah surah;
  final bool isDark;
  final Color textColor;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    final surface = isDark ? AppTheme.dark3 : AppTheme.light2;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.kGold.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '${surah.number}',
                  style: TextStyle(
                    color: AppTheme.kGold,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    surah.name,
                    style: TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 18,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        '${surah.numberOfAyahs} آية',
                        style: TextStyle(fontSize: 11, color: mutedColor),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: surah.isMakki
                              ? AppTheme.kGold.withOpacity(0.1)
                              : kMadaniah.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          surah.isMakki ? 'مكية' : 'مدنية',
                          style: TextStyle(
                            fontSize: 10,
                            color: surah.isMakki ? AppTheme.kGold : kMadaniah,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Text(
              surah.englishName,
              style: TextStyle(fontSize: 12, color: mutedColor),
            ),
          ],
        ),
      ),
    );
  }
}
