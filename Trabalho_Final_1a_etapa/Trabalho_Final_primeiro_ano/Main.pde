void setup() {
  size(800, 600);

  largCel = width / (float)COL;
  altCel = height / (float)LIN;

  fundo_menu = loadImage("coelhos.jpeg");
  fundo = loadImage("fundo_grama.png");
  arbusto = loadImage("arbusto.png");
  fundo_gameoverVitoria= loadImage("vitoria.jpeg");
  fonteDaydream = createFont("Daydream DEMO.otf", 16);
  fundo_gameoverDerrota = loadImage("guaxinimderrotado.png");
 
  iniciarJogo();
}

void draw() {
  switch (estadoAtual) {

  case MENU:
    atualizaMenu();
    desenhaMenu();
    break;

  case EXPLORACAO:
    atualizaExploracao();
    desenhaExploracao();
    break;

  case BATALHA:
    atualizaBatalha();
    desenhaBatalha();
    break;

  case GAMEOVER:
    atualizaGameOver();
    desenhaGameOver();
    break;
  }
}
