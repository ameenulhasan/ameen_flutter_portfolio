import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/portfolio_data.dart';
import '../utils/pdf_opener_stub.dart'
    if (dart.library.io) '../utils/pdf_opener_io.dart';

class ResumeSheetDialog extends StatelessWidget {
  const ResumeSheetDialog({super.key});

  String _plainTextResume() {
    final buffer = StringBuffer()
      ..writeln(PortfolioData.fullName.toUpperCase())
      ..writeln(PortfolioData.headline)
      ..writeln(
        '${PortfolioData.email} | ${PortfolioData.phone} | ${PortfolioData.linkedInUrl} | ${PortfolioData.githubUrl}',
      )
      ..writeln('\nPROFESSIONAL SUMMARY')
      ..writeln(PortfolioData.summary)
      ..writeln('\nTECHNICAL SKILLS');

    for (final group in PortfolioData.skillGroups) {
      buffer.writeln(
        '- ${group.title} (${group.proficiencyLabel}): ${group.skills.join(', ')}',
      );
    }

    buffer.writeln('\nWORK EXPERIENCE');
    for (final exp in PortfolioData.experiences) {
      buffer.writeln('${exp.role} | ${exp.company}, ${exp.location} | ${exp.period}');
      if (exp.subPeriod != null) {
        buffer.writeln('  (${exp.subPeriod})');
      }
      for (final bullet in exp.highlights) {
        buffer.writeln('  • $bullet');
      }
    }

    buffer.writeln('\nPROJECTS');
    for (final proj in PortfolioData.projects) {
      buffer.writeln('${proj.title} [${proj.badge}]');
      for (final h in proj.highlights) {
        buffer.writeln('  • $h');
      }
    }

    buffer.writeln('\nEDUCATION');
    for (final edu in PortfolioData.education) {
      buffer.writeln('${edu.degree} — ${edu.institution} (${edu.period})');
    }
    return buffer.toString();
  }

  Future<void> _openPdf(BuildContext context) async {
    final ok = await openBundledResumePdf();
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open Ameenul_Hasan_Resume.pdf'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760, maxHeight: 720),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 12, 12),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isCompact = constraints.maxWidth < 520;
                  final openBtn = FilledButton.icon(
                    onPressed: () => _openPdf(context),
                    icon: const Icon(Icons.open_in_new, size: 16),
                    label: const Text('Open PDF'),
                  );
                  final copyBtn = FilledButton.tonalIcon(
                    onPressed: () async {
                      await Clipboard.setData(
                        ClipboardData(text: _plainTextResume()),
                      );
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('ATS Resume text copied to clipboard'),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.copy, size: 16),
                    label: const Text('Copy Text'),
                  );

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.picture_as_pdf_outlined),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'ATS Resume Preview',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          if (!isCompact) ...[
                            openBtn,
                            const SizedBox(width: 8),
                            copyBtn,
                            const SizedBox(width: 4),
                          ],
                          IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.close),
                            tooltip: 'Close',
                          ),
                        ],
                      ),
                      if (isCompact) ...[
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [openBtn, copyBtn],
                        ),
                      ],
                    ],
                  );
                },
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: SelectableText(
                  _plainTextResume(),
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
