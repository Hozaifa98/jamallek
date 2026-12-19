import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../../app_config.dart';
import '../../state/app_scope.dart';
import '../format.dart';
import '../theme.dart';
import '../widgets/warnings_box.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = AppScope.repoOf(context);
    final p = Palette.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('عن التطبيق')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 32),
        children: [
          Text(AppConfig.appName,
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: p.ink)),
          const SizedBox(height: 4),
          Text('نسخة ${arNum(AppConfig.version)}',
              style: TextStyle(fontSize: 12.5, color: p.muted)),
          const SizedBox(height: 16),
          Text(
            'التطبيق ده فيه وصفات طبيعية تتعمل من حاجات موجودة في البيت: '
            'للبشرة والشعر والجسم، ووصفات للبيت نفسه. كل وصفة فيها المكونات '
            'بالكمية، والخطوات، والوقت، وكام مرة في الأسبوع، وتحذيرات مكتوبة '
            'بالعربي المصري.',
            style: TextStyle(fontSize: 14, color: p.ink, height: 1.8),
          ),
          const SizedBox(height: 16),
          SafetyNote(text: repo.safety),
          const SizedBox(height: 24),
          Text('التراخيص',
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: p.ink)),
          const SizedBox(height: 12),
          const _LicenseTile(
            note: 'الكود اللي التطبيق مبني عليه — morphcook-refined، ترخيص MIT من Cedric Mössner (The Morpheus). نص الترخيص بالإنجليزي زي ما هو:',
            title: 'morphcook-refined',
            subtitle: 'MIT License · Cedric Mössner (The Morpheus)',
            asset: 'assets/licenses/MORPHCOOK-MIT.txt',
          ),
          const SizedBox(height: 10),
          const _LicenseTile(
            note: 'خط IBM Plex Sans Arabic — ترخيص OFL 1.1 من IBM. نص الترخيص بالإنجليزي زي ما هو:',
            title: 'IBM Plex Sans Arabic',
            subtitle: 'SIL Open Font License 1.1 · IBM Corp.',
            asset: 'assets/licenses/OFL-IBMPlexSansArabic.txt',
          ),
          const SizedBox(height: 10),
          const _LicenseTile(
            note: 'أيقونة السبراي من Material Symbols — ترخيص Apache 2.0 من Google. نص الترخيص بالإنجليزي زي ما هو:',
            title: 'Material Symbols',
            subtitle: 'Apache License 2.0 · Google LLC',
            asset: 'assets/licenses/APACHE-2.0-MaterialSymbols.txt',
          ),
        ],
      ),
    );
  }
}

class _LicenseTile extends StatelessWidget {
  final String note;
  final String title;
  final String subtitle;
  final String asset;

  const _LicenseTile({
    required this.note,
    required this.title,
    required this.subtitle,
    required this.asset,
  });

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(note,
            style: TextStyle(fontSize: 12.5, color: p.ink, height: 1.7)),
        const SizedBox(height: 6),
        Container(
      decoration: BoxDecoration(
        color: p.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.line),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          iconColor: p.muted,
          collapsedIconColor: p.muted,
          title: Text(title,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: p.ink)),
          subtitle: Text(subtitle,
              style: TextStyle(fontSize: 12, color: p.muted)),
          children: [
            FutureBuilder<String>(
              future: rootBundle.loadString(asset),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Padding(
                    padding: EdgeInsets.all(8),
                    child: SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  );
                }
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: p.bg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SelectableText(
                    snapshot.data!,
                    style: TextStyle(
                        fontSize: 11.5, color: p.muted, height: 1.6),
                  ),
                );
              },
            ),
          ],
        ),
      ),
        ),
      ],
    );
  }
}
