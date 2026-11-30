import 'package:test/test.dart';
import '../src/N1-E2_BBS_BryanBellinaso.dart';

void main() {
  test('recusa mensagem com visualizacoes negativas', () {
    expect(
      () => Mensagem(
        id: 1,
        area: 'GERAL',
        titulo: 'Teste',
        autor: 'Bryan',
        conteudo: 'Conteudo',
        visualizacoes: -1,
      ),
      throwsA(isA<AssertionError>()),
    );
  });

  test('aceita mensagem com zero visualizacoes', () {
    final m = Mensagem(
      id: 2,
      area: 'GERAL',
      titulo: 'Teste',
      autor: 'Bryan',
      conteudo: 'Conteudo',
      visualizacoes: 0,
    );
    expect(m.visualizacoes, 0);
  });
}
