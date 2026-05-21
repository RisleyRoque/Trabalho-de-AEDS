/* ================= INPUT GLOBAL ================= */

void keyPressed() {
  switch(estadoAtual) {

  case MENU:
    if (key == ' ') {
      estadoAtual = Estado.EXPLORACAO;
    }
    break;

  case EXPLORACAO:
    break;

  case BATALHA:
    if (atacanteAtual != null && ehDaEquipe(atacanteAtual, equipeHeroi)) {
      if (key == '1') {
        heroiAtaca();
        proximoTurno();
      } else if (key == '2') {
        aumentarAgilidade();
        proximoTurno();
      }
    }
    break;

  case GAMEOVER:
    if (key == 'r' || key == 'R') {
      iniciarJogo();
    }
    break;
  }

  if (key == 'r' || key == 'R') {
    iniciarJogo();
  }
}
