/* IMAGENS */
PImage fundo;
PImage fundo_menu;
PImage arbusto;
PImage fundo_gameoverDerrota;
PImage fundo_gameoverVitoria;

/* FONTE PRO MENU */
PFont fonteDaydream;

/* CONSTANTES DO MAPA */
final int LIN = 15;
final int COL = 20;
final int TAXA_OBSTACULOS = 10;

final int HEROI_X_INICIAL = 2;
final int HEROI_Y_INICIAL = 2;

// você pediu para manter 200
final long COOLDOWN_HEROI = 200;
final long COOLDOWN_INIMIGO = 2000;

float largCel, altCel;

/* MAPA */
boolean[][] mapa = new boolean[COL][LIN]; // true = pode ocupar / false = obstaculo

/* EQUIPES */
Equipe equipeHeroi;
Equipe equipeInimiga;
Equipe[] equipesInimigas;

/* BATALHA */
Personagem[] fila = new Personagem[6];
int turnoAtual = 0;

Personagem atacanteAtual = null;
Personagem alvoAtual = null;
long tempoAlvoVisivel = 0;
Personagem ultimoAtacante = null;
Personagem ultimoAlvo = null;

String mensagemBatalha = "A batalha começou!";
long tempoTurnoInimigo = 0;

/* GAME OVER */
boolean vitoria = false;
