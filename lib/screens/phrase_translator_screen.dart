import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:multi_converter_pwa/data/phrase_data.dart';

class PhraseTranslatorScreen extends StatefulWidget {
  const PhraseTranslatorScreen({super.key});

  @override
  State<PhraseTranslatorScreen> createState() => _PhraseTranslatorScreenState();
}

class _PhraseTranslatorScreenState extends State<PhraseTranslatorScreen> {
  String _selectedLanguage = 'Inglés';
  String _searchQuery = '';
  int? _expandedCategoryIndex;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final languageCode = PhraseData.languageCodes[_selectedLanguage]!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Traductor de Frases'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Language Selector
          Container(
            padding: const EdgeInsets.all(16),
            color: colorScheme.primaryContainer.withOpacity(0.3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selecciona el idioma',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: PhraseData.languages.length,
                    itemBuilder: (context, index) {
                      final language = PhraseData.languages[index];
                      final isSelected = language == _selectedLanguage;
                      final flag = PhraseData.countryFlags[language]!;

                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(flag, style: const TextStyle(fontSize: 20)),
                              const SizedBox(width: 6),
                              Text(language),
                            ],
                          ),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _selectedLanguage = language;
                                _expandedCategoryIndex = null;
                              });
                            }
                          },
                          selectedColor: colorScheme.primaryContainer,
                          checkmarkColor: colorScheme.onPrimaryContainer,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                // Search Bar
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Buscar frase...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _searchQuery = '';
                              });
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: colorScheme.surface,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value.toLowerCase();
                    });
                  },
                ),
              ],
            ),
          ),
          // Categories and Phrases
          Expanded(
            child: _searchQuery.isEmpty
                ? _buildCategoryList(languageCode, colorScheme)
                : _buildSearchResults(languageCode, colorScheme),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryList(String languageCode, ColorScheme colorScheme) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: PhraseData.categories.length,
      itemBuilder: (context, index) {
        final category = PhraseData.categories[index];
        final isExpanded = _expandedCategoryIndex == index;

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Column(
            children: [
              ListTile(
                leading: Text(
                  category.icon,
                  style: const TextStyle(fontSize: 32),
                ),
                title: Text(
                  category.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text('${category.phrases.length} frases'),
                trailing: Icon(
                  isExpanded ? Icons.expand_less : Icons.expand_more,
                ),
                onTap: () {
                  setState(() {
                    _expandedCategoryIndex = isExpanded ? null : index;
                  });
                },
              ),
              if (isExpanded)
                ...category.phrases.map((phrase) {
                  return _buildPhraseCard(
                    phrase,
                    languageCode,
                    colorScheme,
                  );
                }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSearchResults(String languageCode, ColorScheme colorScheme) {
    final results = <Phrase>[];
    
    for (final category in PhraseData.categories) {
      for (final phrase in category.phrases) {
        if (phrase.spanish.toLowerCase().contains(_searchQuery) ||
            phrase.translations[languageCode]!
                .toLowerCase()
                .contains(_searchQuery)) {
          results.add(phrase);
        }
      }
    }

    if (results.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64,
              color: colorScheme.onSurface.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No se encontraron frases',
              style: TextStyle(
                fontSize: 18,
                color: colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: results.length,
      itemBuilder: (context, index) {
        return _buildPhraseCard(
          results[index],
          languageCode,
          colorScheme,
        );
      },
    );
  }

  Widget _buildPhraseCard(
    Phrase phrase,
    String languageCode,
    ColorScheme colorScheme,
  ) {
    final translation = phrase.translations[languageCode]!;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceVariant.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      phrase.spanish,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      translation,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy),
                tooltip: 'Copiar traducción',
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: translation));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Traducción copiada'),
                      duration: const Duration(seconds: 2),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: colorScheme.primaryContainer,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
