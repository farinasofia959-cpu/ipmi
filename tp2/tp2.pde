PImage portada;
PImage steve;
PImage pico;
PImage espada;
PImage creeper;
PImage zombi;
PImage finalImg;

int pantalla = 0;

float[] sx = new float[120];
float[] sy = new float[120];
float[] sp = new float[120];

void setup() {
  size(640, 480);

  portada = loadImage("minecraft1.png");
  steve = loadImage("steve.png");
  pico = loadImage("pico.png");
  espada = loadImage("espada.png");
  creeper = loadImage("creeper.png");
  zombi = loadImage("Zombie.png");
  finalImg = loadImage("minecraft4.png");

  for (int i = 0; i < 120; i++) {
    sx[i] = random(width);
    sy[i] = random(height);
    sp[i] = random(0.5, 2);
  }
}

void draw() {

  imageMode(CENTER);
  textAlign(CENTER);
  rectMode(CENTER);

  drawSparks();

  // ================= PANTALLA 1 (PORTADA) =================
  if (pantalla == 0) {

    image(portada, width/2, height/2, width, height);

    // BOTÓN PLAY
    fill(255);
    rect(width/2, height/2 + 150, 120, 50, 10);

    fill(0);
    textSize(20);
    text("PLAY", width/2, height/2 + 156);
  }

  // ================= PANTALLA 2 (EXPLICACIÓN) =================
  if (pantalla == 1) {

    background(255);

    image(steve, width/2 - 150, 220, 120, 160);
    image(pico, width/2, 220, 120, 160);
    image(espada, width/2 + 150, 220, 120, 160);

    fill(0);
    textSize(18);

    text("Minecraft es un juego de mundo abierto", width/2, 60);
    text("donde podés explorar, construir y sobrevivir.", width/2, 90);
    text("Usás herramientas como pico y espada para avanzar.", width/2, 120);
  }

  // ================= PANTALLA 3 (MOBS + SUPERVIVENCIA) =================
  if (pantalla == 2) {

    background(255);

    image(creeper, width/2 - 100, 240, 140, 180);
    image(zombi, width/2 + 100, 240, 140, 180);

    fill(0);
    textSize(18);

    text("En Minecraft existen mobs como Creeper y Zombie", width/2, 60);
    text("En modo supervivencia pueden matarte fácilmente.", width/2, 90);
    text("Tenés que construir, defenderte y sobrevivir.", width/2, 120);
  }

  // ================= PANTALLA 4 (FINAL) =================
  if (pantalla == 3) {

    image(finalImg, width/2, height/2, width, height);

    fill(0, 180);
    rect(width/2, height/2, width, height);

    fill(255);
    textSize(28);
    text("FIN", width/2, 120);

    // BOTÓN REINICIAR
    fill(255);
    rect(width/2, 260, 160, 50, 10);

    fill(0);
    textSize(18);
    text("REINICIAR", width/2, 266);
  }
}

// ================= BRILLITOS =================
void drawSparks() {

  noStroke();
  fill(255, 255, 255, 120);

  for (int i = 0; i < 120; i++) {

    ellipse(sx[i], sy[i], 3, 3);

    sy[i] -= sp[i];

    if (sy[i] < 0) {
      sy[i] = height;
      sx[i] = random(width);
    }
  }
}

// ================= CLICK =================
void mousePressed() {

  // PASAR PANTALLAS
  if (pantalla < 3) {

    pantalla++;
  }

  // REINICIAR
  else {

    pantalla = 0;
  }
}
