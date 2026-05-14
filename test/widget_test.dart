import 'package:flutter_test/flutter_test.dart';

import 'package:majhong/app/mahjong_neuro_arena_app.dart';

void main() {
  testWidgets('home screen renders main sections', (tester) async {
    await tester.pumpWidget(const MahjongNeuroArenaApp());
    await tester.pumpAndSettle();

    expect(find.text('Arena Mahjong'), findsOneWidget);
    expect(find.text('Progression des etoiles'), findsOneWidget);
  });
}
