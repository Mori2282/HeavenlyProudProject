import 'package:flame/game.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stand_arena_flutter/main.dart';

void main() {
  testWidgets('Stand Arena mounts a Flame game', (tester) async {
    await tester.pumpWidget(const StandArenaApp());
    await tester.pump();

    expect(find.text('Stand Arena'), findsOneWidget);
    expect(find.byType(GameWidget<FlameGame>), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
