/* FUNÇÕES DO MAPA */

void gerarMapa() {
  for (int x = 0; x < COL; x++) {
    for (int y = 0; y < LIN; y++) {
      mapa[x][y] = random(100) >= TAXA_OBSTACULOS;
    }
  }

  mapa[HEROI_X_INICIAL][HEROI_Y_INICIAL] = true;
}

boolean podeOcuparCelula(int gridX, int gridY) {
  if (gridX < 0 || gridX >= COL || gridY < 0 || gridY >= LIN) {
    return false;
  }

  return mapa[gridX][gridY];
}

void verificaColisaoComInimigo() {
  for (int i = 0; i < equipesInimigas.length; i++) {

    if (equipesInimigas[i] != null && !equipesInimigas[i].derrotada) {

      if (equipeHeroi.lider.x == equipesInimigas[i].lider.x &&
          equipeHeroi.lider.y == equipesInimigas[i].lider.y) {

        equipeInimiga = equipesInimigas[i];
        iniciarBatalha();
        estadoAtual = Estado.BATALHA;
        return;
      }
    }
  }
}
