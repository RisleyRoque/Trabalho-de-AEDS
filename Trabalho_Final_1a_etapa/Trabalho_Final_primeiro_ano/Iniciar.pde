
void iniciarJogo() {
  gerarMapa();

  equipeHeroi = new Equipe(1, true, HEROI_X_INICIAL, HEROI_Y_INICIAL);

  equipesInimigas = new Equipe[3];

  for (int i = 0; i < equipesInimigas.length; i++) {
    int x;
    int y;

    do {
      x = int(random(COL));
      y = int(random(LIN));
    } while (
      !podeOcuparCelula(x, y) ||
      (x == HEROI_X_INICIAL && y == HEROI_Y_INICIAL)
    );

    equipesInimigas[i] = new Equipe(1, false, x, y);
  }

  equipeInimiga = null;
  turnoAtual = 0;
  atacanteAtual = null;
  alvoAtual = null;
  ultimoAtacante = null;
  ultimoAlvo = null;
  tempoAlvoVisivel = 0;
  mensagemBatalha = "";
  vitoria = false;

  estadoAtual = Estado.MENU;
}
