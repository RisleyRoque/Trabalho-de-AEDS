/* ===== CLASSE FILHA: HERÓI ==== */

class Heroi extends Personagem {

  Heroi(String nome, int vel, int x, int y, int nivel, long cooldown, String nomeSprite) {
    super(nome, vel, x, y, nivel, cooldown, nomeSprite);
  }

  void atualizar() {
    andar_heroi();
  }

  void andar_heroi() {
    if (podeAgir() && keyPressed) {
      int novoX = x;
      int novoY = y;
      boolean moveu = false;

      switch(key) {
      case 'w':
      case 'W':
        novoY--;
        moveu = true;
        break;
      case 's':
      case 'S':
        novoY++;
        moveu = true;
        break;
      case 'a':
      case 'A':
        novoX--;
        moveu = true;
        break;
      case 'd':
      case 'D':
        novoX++;
        moveu = true;
        break;
      }

      if (moveu && podeOcuparCelula(novoX, novoY)) {
        x = novoX;
        y = novoY;
        registrarAcao();
      }
    }
  }
}
