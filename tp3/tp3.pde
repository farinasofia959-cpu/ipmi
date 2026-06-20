PImage referencia;

float tamBase = 25;
float rotacion = 0;

void setup() {
  size(800, 400);

  // Cargar imagen de referencia
  referencia = loadImage("04.jpg");
}

void draw() {
  background(220);

  // Imagen de referencia a la izquierda
  image(referencia, 0, 0, 400, 400);

  // Fondo rojo del dibujo
  fill(255, 0, 0);
  noStroke();
  rect(400, 0, 400, 400);

  dibujarPatron(600, 200);

  fill(0);
  textSize(14);
  
}

void dibujarPatron(float cx, float cy) {

  pushMatrix();

  translate(cx, cy);
  rotate(rotacion);

  int columnas = 7;
  int filas = 7;
  float espacio = 50;

  for (int i = 0; i < columnas; i++) {

    for (int j = 0; j < filas; j++) {

      float x = (i - 3) * espacio;
      float y = (j - 3) * espacio;

      float distancia = dist(mouseX, mouseY, x + cx, y + cy);

      float tam = calcularTamano(distancia);

      if ((i + j) % 2 == 0) {
        stroke(0, 180, 170);
      } else {
        stroke(180);
      }

      strokeWeight(2);
      noFill();

      ellipse(x, y, tam, tam);
    }
  }

  popMatrix();
}

// Función que retorna valor
float calcularTamano(float d) {
  return map(d, 0, 500, tamBase + 15, tamBase);
}

// Función que NO retorna valor
void reiniciar() {
  tamBase = 25;
  rotacion = 0;
}

void mousePressed() {
  tamBase = random(15, 40);
}

void keyPressed() {

  if (key == 'r' || key == 'R') {
    reiniciar();
  } else {
    rotacion += radians(10);
  }
}
