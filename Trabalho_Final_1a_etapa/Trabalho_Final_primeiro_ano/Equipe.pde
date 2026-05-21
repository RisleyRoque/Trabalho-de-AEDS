/* ===== CLASSE EQUIPE ==== */

class Equipe {
  int nivel;
  Personagem[] membros;
  Personagem lider;

  int xp;
  int xp_proxNivel;

  boolean derrotada = false;

  Equipe(int nivel, boolean ehHeroi, int x, int y) {
    this.nivel = nivel;

    membros = new Personagem[3];

    xp = 0;
    xp_proxNivel = 100;

    if (ehHeroi) {
      inicializaHerois(x, y);
    } else {
      inicializaInimigos(x, y);
    }

    lider = membros[0];
  }

  void inicializaHerois(int x, int y) {
    membros[0] = new Heroi("Coelho Azul", 5, x, y, nivel, COOLDOWN_HEROI, "coelhoAzul.png");
    membros[1] = new Heroi("Coelho Marrom", 4, x, y, nivel, COOLDOWN_HEROI, "coelhoMarrom.png");
    membros[2] = new Heroi("Coelho Rosa", 3, x, y, nivel, COOLDOWN_HEROI, "coelhoRosa.png");
  }

  void inicializaInimigos(int x, int y) {
    membros[0] = new Inimigo("Guaxinim Cinza", 4, x, y, nivel, COOLDOWN_INIMIGO, "guaxinimCinza.png");
    membros[1] = new Inimigo("Guaxinim Vermelho", 3, x, y, nivel, COOLDOWN_INIMIGO, "guaxinimVermelho.png");
    membros[2] = new Inimigo("Guaxinim Amarelo", 2, x, y, nivel, COOLDOWN_INIMIGO, "guaxinimAmarelo.png");
  }

  void atualizar() {
    if (lider != null) {
      lider.atualizar();

      for (int i = 1; i < membros.length; i++) {
        membros[i].x = lider.x;
        membros[i].y = lider.y;
      }
    }
  }

  void desenhar() {
    if (lider != null) {
      lider.desenhar();
    }
  }

  void ganhaXP(int qtdXP) {
    xp += qtdXP;

    if (xp >= xp_proxNivel) {
      levelUp();
    }
  }

  void levelUp() {
    xp -= xp_proxNivel;
    nivel++;

    xp_proxNivel = int(xp_proxNivel * 1.5);

    atualizaAtributosEquipe();
  }

  void atualizaAtributosEquipe() {
    for (int i = 0; i < membros.length; i++) {
      if (membros[i] != null) {
        membros[i].hpMax = nivel * 50;
        membros[i].hpAtual = membros[i].hpMax;
        membros[i].atq = nivel * 10 + int(random(1, 6));
        membros[i].def = nivel * 5;
        membros[i].nivelPersonagem = nivel;
        membros[i].vel += 1;
      }
    }
  }

  boolean equipeDerrotada() {
    for (int i = 0; i < membros.length; i++) {
      if (membros[i] != null && membros[i].taVivo()) {
        return false;
      }
    }

    return true;
  }
}
