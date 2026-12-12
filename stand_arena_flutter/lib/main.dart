import 'package:flame/game.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const StandArenaApp());

class StandArenaApp extends StatelessWidget {
  const StandArenaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stand Arena',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(title: const Text('Stand Arena')),
        body: SafeArea(
          child: GameWidget<FlameGame>.controlled(gameFactory: FlameGame.new),
        ),
      ),
    );
  }
}
