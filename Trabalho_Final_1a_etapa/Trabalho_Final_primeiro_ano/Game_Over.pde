/* ================== GAME OVER ================= */

void desenhaGameOver() {
  background(0);
  textAlign(CENTER, CENTER);

  if (vitoria) {
    background(0);
    pushStyle();

    image(fundo_gameoverVitoria, 0, 0, width, height);

    fill(255);
    textAlign(CENTER);

    textFont(fonteDaydream);
    textSize(48);

    text("VOCE GANHOU", width/2, height/2 - 60);

    textSize(16);
    text("Parabens :)", width/2, height - 30);

    popStyle();
  }

  if (!vitoria) {
    background(0);
    pushStyle();

    image(fundo_gameoverDerrota, 0, 0, width, height);

    fill(255);
    textAlign(CENTER);

    textFont(fonteDaydream);
    textSize(48);

    text("DERROTA", width/2, height/2 - 60);

    textSize(16);
    text("Pressione R para reiniciar", width/2, height - 30);

    popStyle();
  }
}



void desenhaGameOver1() {
 
  background(0);
  textAlign(CENTER, CENTER);
 
  if(vitoria){
   
    background(0);
    pushStyle();
   
    image(fundo_gameoverVitoria, 0, 0, width, height);
 
    fill(255);
    textAlign(CENTER);
 
    textFont(fonteDaydream);
    textSize(16);
 
    text("VOCE GANHOU", width/2, height/2 - 60);

    textSize(16);
 
    text("Parabens )", width/2, height - 30);
 
    popStyle();
  }
 
  if(!vitoria){
   
    background(0);
    pushStyle();
   
    image(fundo_gameoverDerrota, 0, 0, width, height);
 
    fill(255);
    textAlign(CENTER);
 
    textFont(fonteDaydream);
    textSize(48);
 
    text("DERROTA", width/2, height/2 - 60);

    textSize(16);
 
    text("Pressione R para reiniciar", width/2, height - 30);
 
    popStyle();
   
  }
 
}


void atualizaGameOver() {
}
