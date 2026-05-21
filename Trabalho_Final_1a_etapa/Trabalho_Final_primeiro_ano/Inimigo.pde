/* ===== CLASSE FILHA: INIMIGO ==== */

class Inimigo extends Personagem {
  
  Inimigo(String nome, int vel, int x, int y, int nivel, long cooldown, String nomeSprite) {
    super(nome, vel, x, y, nivel, cooldown, nomeSprite);
    this.hpMax = nivel * 20;
    this.hpAtual = hpMax;
  }

  void atualizar() {
    andar_inimigo();
  }

  void andar_inimigo() {
    if (podeAgir()) {
      int novoX = x;
      int novoY = y;

      int direcao = int(random(4));

      switch(direcao) {
      case 0: novoY--; break;
      case 1: novoY++; break;
      case 2: novoX--; break;
      case 3: novoX++; break;
      }

      if (podeOcuparCelula(novoX, novoY)) {
        x = novoX;
        y = novoY;
      }

      registrarAcao();
    }
  }
  
    
}
