import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:svanta/features/aarti/application/aarti_providers.dart';
import 'package:svanta/features/aarti/data/aarti_repository.dart';
import 'package:svanta/features/aarti/domain/aarti.dart';
import 'package:svanta/features/aarti/presentation/aarti_list_screen.dart';
import 'package:svanta/features/favorites/application/favorites_controller.dart';

class _FakeAartiRepository implements AartiRepository {
  @override
  Future<List<Aarti>> loadAll() async => const [
        Aarti(
          id: 'a01',
          title: 'श्री गणेशाची आरती (१)',
          deity: 'Ganesha',
          category: 'aarti',
          language: 'mr',
          firstLine: 'सुखकर्ता दुःखहर्ता',
          text: 'सुखकर्ता दुःखहर्ता वार्ता विघ्नाची ।',
        ),
        Aarti(
          id: 'a04',
          title: 'श्री शंकराची आरती',
          deity: 'Shiva',
          category: 'aarti',
          language: 'mr',
          firstLine: 'लवथवती विक्राळा',
          text: 'लवथवती विक्राळा ब्रह्मांडी माळा ।',
        ),
      ];
}

void main() {
  testWidgets('Library screen renders the loaded aartis and a search field',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          aartiRepositoryProvider.overrideWithValue(_FakeAartiRepository()),
        ],
        child: const MaterialApp(home: AartiListScreen()),
      ),
    );

    // First frame: loading. Next microtask: the future resolves. Then rebuild.
    await tester.pump();
    await tester.pump();

    expect(find.text('श्री गणेशाची आरती (१)'), findsOneWidget);
    expect(find.text('श्री शंकराची आरती'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });
}
