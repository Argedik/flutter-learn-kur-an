/// Harfleri grid halinde gösteren ekran.
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../data/dummy_data.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/letter_tile.dart';
import '../../shared/widgets/secondary_button.dart';
import '../../shared/widgets/section_header.dart';

class LettersScreen extends StatefulWidget {
  const LettersScreen({super.key});

  @override
  State<LettersScreen> createState() => _LettersScreenState();
}

class _LettersScreenState extends State<LettersScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final normalizedQuery = _query.trim().toLowerCase();
    final letters = DummyData.letters.where((letter) {
      return letter.titleTr.toLowerCase().contains(normalizedQuery);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Harfler'),
      ),
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Harfler'),
                const SizedBox(height: 12),
                TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: 'Harf adına göre ara (örn: Elif)',
                    prefixIcon: Icon(Icons.search),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _query = value;
                    });
                  },
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: letters.isEmpty
                      ? EmptyState(
                          title: 'Sonuç bulunamadı',
                          description:
                              'Bu aramada eşleşen harf yok. Farklı bir terim deneyebilirsin.',
                          action: SecondaryButton(
                            label: 'Aramayı Temizle',
                            onPressed: () {
                              setState(() {
                                _controller.clear();
                                _query = '';
                              });
                            },
                            isExpanded: false,
                          ),
                        )
                      : GridView.builder(
                          itemCount: letters.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 1.05,
                          ),
                          itemBuilder: (context, index) {
                            final letter = letters[index];
                            return LetterTile(
                              letter: letter,
                              onTap: () => context.goNamed(
                                AppRoute.letterDetail.name,
                                pathParameters: {'id': letter.id},
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
