/* ================== MENU ================= */

void desenhaMenu() {
  background(0);
  pushStyle();

  image(fundo_menu, 0, 0, width, height);

  fill(255);
  textAlign(CENTER);

  textFont(fonteDaydream);
  textSize(48);

  text("TRABALHO DE AEDS", width/2, height/2 - 60);

  textSize(16);
  text("Pressione ESPACO para jogar", width/2, height - 30);

  popStyle();
}

void atualizaMenu() {
}
