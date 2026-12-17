final int SEGMENTS = 26;

final float SPACING = 20;

final float EASING = 0.07;

final float MAX_SPEED = 9;

final float LEG_LENGTH = 28;

color BACKGROUND;
color GLOW;

float[] x = new float[SEGMENTS];
float[] y = new float[SEGMENTS];

float targetX;
float targetY;

float headAngle = 0;

float walkPhase = 0;

void setup() {
  size(900, 600);

  BACKGROUND = color(12, 12, 18);
  GLOW = color(90, 255, 190);

  targetX = width / 2;
  targetY = height / 2;

  for (int i = 0; i < SEGMENTS; i++) {
    x[i] = width / 2 - i * SPACING;
    y[i] = height / 2;
  }
}

void draw() {
  background(BACKGROUND);

  updateCentipede();

  drawLegs();
  drawSpine();
  drawVertebrae();
  drawSkull();
}

void mouseMoved() {
  targetX = mouseX;
  targetY = mouseY;
}

void mouseDragged() {
  targetX = mouseX;
  targetY = mouseY;
}

float radiusOf(int i) {
  return 10 - 5.0 * i / SEGMENTS;
}

color boneColor(int i) {
  int shade = max(70, 240 - i * 5);

  return color(shade, shade - 3, shade - 15);
}

float facing(int i) {
  return (i == 0) ? headAngle : atan2(y[i - 1] - y[i], x[i - 1] - x[i]);
}

void updateCentipede() {
  float dx = targetX - x[0];
  float dy = targetY - y[0];

  float distance = dist(0, 0, dx, dy);

  if (distance > 0.5) {
    float step = min(distance * EASING, MAX_SPEED);

    x[0] += dx / distance * step;
    y[0] += dy / distance * step;

    headAngle = atan2(dy, dx);

    walkPhase += step * 0.3;
  }

  for (int i = 1; i < SEGMENTS; i++) {
    float gapX = x[i - 1] - x[i];
    float gapY = y[i - 1] - y[i];
    float gap = dist(0, 0, gapX, gapY);

    if (gap > 0) {
      x[i] = x[i - 1] - gapX / gap * SPACING;
      y[i] = y[i - 1] - gapY / gap * SPACING;
    }
  }
}

void drawLegs() {
  strokeWeight(2);

  for (int i = 1; i < SEGMENTS; i++) {
    stroke(boneColor(i));
    fill(boneColor(i));

    float a = facing(i);
    float fwdX = cos(a);
    float fwdY = sin(a);
    float sideX = -fwdY;
    float sideY = fwdX;

    for (int side = -1; side <= 1; side += 2) {
      float swing = sin(walkPhase - i * 0.5 + (side == 1 ? PI : 0)) * 10;

      float hipX = x[i] + sideX * side * radiusOf(i);
      float hipY = y[i] + sideY * side * radiusOf(i);

      float kneeX = x[i] + sideX * side * LEG_LENGTH * 0.6 + fwdX * swing * 0.4;
      float kneeY = y[i] + sideY * side * LEG_LENGTH * 0.6 + fwdY * swing * 0.4;

      float footX = x[i] + sideX * side * LEG_LENGTH + fwdX * swing;
      float footY = y[i] + sideY * side * LEG_LENGTH + fwdY * swing;

      line(hipX, hipY, kneeX, kneeY);
      line(kneeX, kneeY, footX, footY);

      fill(BACKGROUND);
      ellipse(kneeX, kneeY, 6, 6);

      fill(boneColor(i));
      ellipse(footX, footY, 4, 4);
    }
  }
}

void drawSpine() {
  strokeWeight(3);

  for (int i = SEGMENTS - 1; i >= 1; i--) {
    stroke(boneColor(i));
    line(x[i], y[i], x[i - 1], y[i - 1]);
  }
}

void drawVertebrae() {
  for (int i = SEGMENTS - 1; i >= 1; i--) {
    float r = radiusOf(i);

    fill(BACKGROUND);
    stroke(boneColor(i));
    strokeWeight(2);

    ellipse(x[i], y[i], 2 * r, 2 * r);

    float a = facing(i);
    float sideX = -sin(a);
    float sideY = cos(a);

    strokeWeight(1.5);
    line(x[i] - sideX * r * 0.8, y[i] - sideY * r * 0.8,
         x[i] + sideX * r * 0.8, y[i] + sideY * r * 0.8);

    noStroke();
    fill(boneColor(i));
    ellipse(x[i], y[i], 4, 4);
  }
}

void drawSkull() {
  pushMatrix();

  translate(x[0], y[0]);

  rotate(headAngle);

  stroke(boneColor(0));
  strokeWeight(2.5);
  for (int side = -1; side <= 1; side += 2) {
    line(12, side * 6, 24, side * 10);
    line(24, side * 10, 32, side * 3);
  }

  strokeWeight(1.5);
  for (int side = -1; side <= 1; side += 2) {
    float ang = side * 0.55 + sin(frameCount * 0.1) * 0.15;

    line(6, side * 9, 6 + cos(ang) * 28, side * 9 + sin(ang) * 28);
  }

  fill(BACKGROUND);
  stroke(boneColor(0));
  strokeWeight(2);
  ellipse(0, 0, 32, 28);

  for (int side = -1; side <= 1; side += 2) {
    fill(0);
    stroke(boneColor(0));
    ellipse(7, side * 7, 10, 10);

    noStroke();
    fill(GLOW);
    ellipse(7.5, side * 7, 5, 5);
  }

  stroke(boneColor(0));
  strokeWeight(1.5);
  noFill();
  triangle(12, -2, 16, 0, 12, 2);

  popMatrix();
}
