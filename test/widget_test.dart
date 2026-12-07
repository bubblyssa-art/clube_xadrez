import 'package:flutter_test/flutter_test.dart';
import 'package:clube_xadrez/main.dart';

void main() {
  testWidgets('mostra a tela inicial e o jogador de exemplo', (tester) async {
    await tester.pumpWidget(const ClubeXadrezApp());

    expect(find.text('Clube de Xadrez'), findsOneWidget);
    expect(find.text('Pedro'), findsOneWidget);
    expect(find.textContaining('Categoria: Iniciante'), findsOneWidget);
    expect(find.textContaining('Equipe: Torre'), findsOneWidget);
  });
}
