import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    return SegmentedButton<String>(
      segments: [
        ButtonSegment(value: 'ar', label: Text(language.text('arabic'))),
        ButtonSegment(value: 'fr', label: Text(language.text('french'))),
      ],
      selected: {language.language},
      onSelectionChanged: (value) => language.setLanguage(value.first),
    );
  }
}
