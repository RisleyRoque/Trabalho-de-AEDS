/* ===== CLASSE PAI ABSTRATA - PERSONAGEM ==== */

abstract class Personagem {
  String nome;
  int hpAtual, hpMax;
  int vel;
  int atq;
  int def;
  int nivelPersonagem;
  int x, y;

  PImage sprite;

  long lastActionTime;
  long cooldown;

  Personagem(String nome, int vel, int x, int y, int nivel, long cooldown, String nomeSprite) {
    this.nome = nome;
    this.vel = vel;
    this.x = x;
    this.y = y;
    this.cooldown = cooldown;
    this.lastActionTime = 0;
    this.nivelPersonagem = nivel;

    this.hpMax = nivel * 50;
    this.hpAtual = hpMax;
    this.atq = nivel * 10 + int(random(1, 6));
    this.def = nivel * 5;

    sprite = loadImage(nomeSprite);
    sprite.resize(width / COL, height / LIN);
  }
  
  int decisao(){
    int chance = (int)random(0,10);
    
    if(chance < 5){
      return 0;
    }
    else{
      return 1;
    }
  }

  boolean podeAgir() {
    return millis() - lastActionTime >= cooldown;
  }

  void registrarAcao() {
    lastActionTime = millis();
  }

  boolean taVivo() {
    return hpAtual > 0;
  }

  abstract void atualizar();

  void desenhar() {
    float px = x * largCel;
    float py = y * altCel;
    image(sprite, px, py, largCel, altCel);
  }
}
