/* ================== EXPLORAÇÃO ================= */

void desenhaExploracao() {
  background(0);

  desenhaMapa();

  equipeHeroi.desenhar();

  for (int i = 0; i < equipesInimigas.length; i++) {
    if (equipesInimigas[i] != null && !equipesInimigas[i].derrotada) {
      equipesInimigas[i].desenhar();
    }
  }

  fill(0, 150);
  rect(0, height - 35, width, 35);

  fill(255);
  textAlign(LEFT, CENTER);
  textSize(14);
  text("Nivel   " + equipeHeroi.nivel + "  XP   " + equipeHeroi.xp + "/" + equipeHeroi.xp_proxNivel, 15, height - 18);
}

void desenhaMapa() {
  for (int x = 0; x < COL; x++) {
    for (int y = 0; y < LIN; y++) {
      float px = x * largCel;
      float py = y * altCel;

      if (mapa[x][y]) {
        image(fundo, px, py, largCel, altCel);
      } else {
        image(arbusto, px, py, largCel, altCel);
      }
    }
  }
}

void atualizaExploracao() {
  equipeHeroi.atualizar();

  for (int i = 0; i < equipesInimigas.length; i++) {
    if (equipesInimigas[i] != null && !equipesInimigas[i].derrotada) {
      equipesInimigas[i].atualizar();
    }
  }

  verificaColisaoComInimigo();

  if (todosInimigosDerrotados()) {
    vitoria = true;
    estadoAtual = Estado.GAMEOVER;
  }
}
