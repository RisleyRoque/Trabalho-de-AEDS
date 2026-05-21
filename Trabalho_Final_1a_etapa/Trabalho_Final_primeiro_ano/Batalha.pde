
/* ================== BATALHA ================= */

void iniciarBatalha() {
  for (int i = 0; i < 3; i++) {
    fila[i] = equipeHeroi.membros[i];
    fila[i + 3] = equipeInimiga.membros[i];
  }

  ordenarFila();

  turnoAtual = 0;
  ajustarTurno();

  atacanteAtual = fila[turnoAtual];
  alvoAtual = null;
  ultimoAtacante = null;
  ultimoAlvo = null;

  mensagemBatalha = "Uma batalha começou!";
  tempoTurnoInimigo = millis();
}

void desenhaBatalha() {
  background(30, 40, 60);

  // ===== TÍTULO =====
  fill(255);
  textAlign(CENTER);

  if (fonteDaydream != null) {
    textFont(fonteDaydream);
  }

  textSize(12);   // fonte menor para o título
  text("BATALHA", width/2, 35);

  // Volta para a fonte padrão para o restante da interface
  textFont(createFont("Arial", 12));

  // ===== PAINÉIS =====
  fill(55, 85, 135);
  rect(35, 90, 300, 345, 15);

  fill(135, 65, 65);
  rect(455, 90, 300, 345, 15);

  // ===== TÍTULOS DAS COLUNAS =====
  fill(255);
  textSize(22);
  text("HERÓIS", 185, 125);
  text("INIMIGOS", 605, 125);

  // ===== PERSONAGENS =====
  for (int i = 0; i < 3; i++) {
    desenhaPersonagemBatalha(
      equipeHeroi.membros[i],
      85,
      170 + i * 85
    );
  }

  for (int i = 0; i < 3; i++) {
    desenhaPersonagemBatalha(
      equipeInimiga.membros[i],
      505,
      170 + i * 85
    );
  }

  // ===== SETA E CÍRCULO =====
  desenhaIndicadoresAtaque();

  // ===== MENSAGEM DA BATALHA =====
  fill(255);
  textAlign(CENTER);
  textSize(16);
  text(mensagemBatalha, width/2, 465);

  // ===== FILA DE INICIATIVA =====
  desenhaFilaIniciativa();

  // ===== INSTRUÇÕES =====
  fill(230);
  textSize(14);

  if (atacanteAtual != null &&
      ehDaEquipe(atacanteAtual, equipeHeroi)) {
    text(
      "Seu turno: 1 = Atacar | 2 = Aumentar agilidade",
      width/2,
      585
    );
  } else {
    text("Turno do inimigo...", width/2, 585);
  }
}
void atualizaBatalha() {
  if (equipeHeroi.equipeDerrotada()) {
    vitoria = false;
    estadoAtual = Estado.GAMEOVER;
    return;
  }

  if (equipeInimiga.equipeDerrotada()) {
    equipeInimiga.derrotada = true;
    equipeHeroi.ganhaXP(50);

    if (todosInimigosDerrotados()) {
      vitoria = true;
      estadoAtual = Estado.GAMEOVER;
    } else {
      estadoAtual = Estado.EXPLORACAO;
    }

    return;
  }

  ajustarTurno();
  atacanteAtual = fila[turnoAtual];

  if (atacanteAtual == null || !atacanteAtual.taVivo()) {
    proximoTurno();
    return;
  }

  if (!ehDaEquipe(atacanteAtual, equipeHeroi)) {
    if (millis() - tempoTurnoInimigo >= 2000) {

      int escolha = atacanteAtual.decisao();

      if (escolha == 1) {
        inimigoAtaca();
      } else if (escolha == 0) {
        aumentarAgilidade();
      }

      proximoTurno();
    }
  }
}

/* ================== DESENHO DA BATALHA ================= */

void desenhaPersonagemBatalha(Personagem p, int x, int y) {
  if (p == null) return;

  fill(240);
  noStroke();
  rect(x - 10, y - 10, 230, 70, 8);

  image(p.sprite, x, y + 5, 40, 40);

  if (!p.taVivo()) {
    fill(0, 150);
    rect(x, y + 5, 40, 40);
  }

  fill(0);
  textAlign(LEFT);
  textSize(12);
  text(p.nome, x + 55, y + 5);
  text("HP: " + p.hpAtual + "/" + p.hpMax, x + 55, y + 23);
  text("VEL: " + p.vel, x + 55, y + 41);

  float porcentagem = p.hpAtual / (float)p.hpMax;

  fill(180);
  rect(x + 55, y + 50, 140, 7);

  fill(0, 200, 0);
  rect(x + 55, y + 50, 140 * porcentagem, 7);
}

void desenhaFilaIniciativa() {
  fill(20);
  rect(40, 490, 720, 55, 10);

  fill(255);
  textAlign(CENTER);
  textSize(8);
  text("FILA DE INICIATIVA", width/2, 507);

  for (int i = 0; i < fila.length; i++) {
    if (fila[i] != null) {
      int x = 70 + i * 115;
      int y = 520;

      if (i == turnoAtual) {
        fill(255, 230, 0);
      } else {
        fill(220);
      }

      rect(x, y, 100, 20, 5);

      fill(0);
      textSize(10);
      textAlign(CENTER, CENTER);

      String nome = fila[i].nome;

      if (!fila[i].taVivo()) {
        nome += " X";
      }

      text(nome, x + 50, y + 10);
    }
  }
}

void desenhaIndicadoresAtaque() {
  if (atacanteAtual == null) return;

  int ax = pegaXBatalha(atacanteAtual);
  int ay = pegaYBatalha(atacanteAtual);

  fill(255, 230, 0);
  noStroke();
  triangle(ax + 22, ay - 28,
           ax + 8,  ay - 8,
           ax + 36, ay - 8);

  if (alvoAtual != null) {
    int bx = pegaXBatalha(alvoAtual);
    int by = pegaYBatalha(alvoAtual);

    noFill();
    stroke(255, 0, 0);
    strokeWeight(4);
    ellipse(bx + 22, by + 22, 58, 58);

    strokeWeight(1);
    noStroke();
  }
}

int pegaXBatalha(Personagem p) {
  for (int i = 0; i < 3; i++) {
    if (equipeHeroi.membros[i] == p) {
      return 85;
    }

    if (equipeInimiga.membros[i] == p) {
      return 505;
    }
  }

  return 0;
}

int pegaYBatalha(Personagem p) {
  for (int i = 0; i < 3; i++) {
    if (equipeHeroi.membros[i] == p) {
      return 170 + i * 85;
    }

    if (equipeInimiga.membros[i] == p) {
      return 170 + i * 85;
    }
  }

  return 0;
}

/* ================== LÓGICA DA BATALHA ================= */

void heroiAtaca() {
  if (atacanteAtual == null) return;
  if (!ehDaEquipe(atacanteAtual, equipeHeroi)) return;

  alvoAtual = primeiroVivo(equipeInimiga);

  if (alvoAtual == null) return;

  int dano = atacanteAtual.atq - alvoAtual.def / 2;

  if (dano < 1) {
    dano = 1;
  }

  alvoAtual.hpAtual -= dano;

  if (alvoAtual.hpAtual < 0) {
    alvoAtual.hpAtual = 0;
  }

  ultimoAtacante = atacanteAtual;
  ultimoAlvo = alvoAtual;

  mensagemBatalha = atacanteAtual.nome + " atacou " + alvoAtual.nome + " e causou " + dano + " de dano";
  tempoAlvoVisivel = millis();
}

void aumentarAgilidade() {
  if (atacanteAtual == null) return;

  atacanteAtual.vel += 1;
  alvoAtual = null;

  mensagemBatalha = atacanteAtual.nome + " aumentou sua agilidade! Velocidade agora: " + atacanteAtual.vel;
}

void inimigoAtaca() {
  if (atacanteAtual == null) return;

  alvoAtual = primeiroVivo(equipeHeroi);

  if (alvoAtual == null) return;

  int dano = atacanteAtual.atq - alvoAtual.def / 2;

  if (dano < 1) {
    dano = 1;
  }

  alvoAtual.hpAtual -= dano;

  if (alvoAtual.hpAtual < 0) {
    alvoAtual.hpAtual = 0;
  }

  ultimoAtacante = atacanteAtual;
  ultimoAlvo = alvoAtual;

  mensagemBatalha = atacanteAtual.nome + " atacou " + alvoAtual.nome + " e causou " + dano + " de dano";
  tempoAlvoVisivel = millis();
}

Personagem primeiroVivo(Equipe equipe) {
  for (int i = 0; i < equipe.membros.length; i++) {
    if (equipe.membros[i] != null && equipe.membros[i].taVivo()) {
      return equipe.membros[i];
    }
  }

  return null;
}

boolean ehDaEquipe(Personagem p, Equipe equipe) {
  for (int i = 0; i < equipe.membros.length; i++) {
    if (equipe.membros[i] == p) {
      return true;
    }
  }

  return false;
}

void proximoTurno() {
  Personagem personagemQueAgiu = atacanteAtual;

  ordenarFila();

  int indiceAtual = 0;

  for (int i = 0; i < fila.length; i++) {
    if (fila[i] == personagemQueAgiu) {
      indiceAtual = i;
      break;
    }
  }

  turnoAtual = indiceAtual + 1;

  if (turnoAtual >= fila.length) {
    turnoAtual = 0;
  }

  ajustarTurno();

  atacanteAtual = fila[turnoAtual];
  tempoTurnoInimigo = millis();
}

void ajustarTurno() {
  int tentativas = 0;

  while (tentativas < fila.length) {
    if (fila[turnoAtual] != null && fila[turnoAtual].taVivo()) {
      return;
    }

    turnoAtual++;

    if (turnoAtual >= fila.length) {
      turnoAtual = 0;
    }

    tentativas++;
  }
}

void ordenarFila() {
  for (int i = 0; i < fila.length - 1; i++) {

    int indiceMaior = i;


    for (int j = i + 1; j < fila.length; j++) {

      int velAtual = iniciativa(fila[j]);
      int velMaior = iniciativa(fila[indiceMaior]);

      if (velAtual > velMaior) {
        indiceMaior = j;
      }
    }

    // Troca os elementos
    Personagem temp = fila[i];
    fila[i] = fila[indiceMaior];
    fila[indiceMaior] = temp;
  }
}

int iniciativa(Personagem p) {
  if (p == null) return -9999;
  if (!p.taVivo()) return -9999;

  return p.vel;
}

boolean todosInimigosDerrotados() {
  for (int i = 0; i < equipesInimigas.length; i++) {
    if (equipesInimigas[i] != null && !equipesInimigas[i].derrotada) {
      return false;
    }
  }

  return true;
}
