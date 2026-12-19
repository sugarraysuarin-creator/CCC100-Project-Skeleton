// COLOR QUIZ
// Shows a color and asks "What color is this?"
// Click one of the three buttons to answer.

// The colors in the quiz. Each one is red, green, blue.
color[] quizColors = {
  color(200, 0, 0),     // red
  color(0, 160, 0),     // green
  color(0, 0, 220),     // blue
  color(120, 40, 160),  // purple
  color(255, 200, 0),   // yellow
  color(255, 130, 0)    // orange
};

// The name of each color, in the same order as above.
String[] colorNames = {"Red", "Green", "Blue", "Purple", "Yellow", "Orange"};

// Which color is being shown right now.
int answer;

// The three names on the buttons.
String[] choices = new String[3];

// The message under the buttons ("Correct!" or "Try again").
String message = "";

// Becomes true once the right answer is clicked.
boolean solved = false;

void setup() {
  size(600, 500);
  textAlign(CENTER, CENTER);
  newQuestion();
}

void draw() {
  background(30);

  // The question.
  fill(255);
  textSize(32);
  text("What color is this?", width / 2, 50);

  // The big color square.
  fill(quizColors[answer]);
  noStroke();
  rect(200, 100, 200, 200);

  // The three buttons.
  textSize(22);
  for (int i = 0; i < 3; i++) {
    float x = 50 + i * 180;
    fill(70);
    rect(x, 340, 140, 60, 10);
    fill(255);
    text(choices[i], x + 70, 370);
  }

  // The result message.
  textSize(26);
  text(message, width / 2, 450);
}

// Runs when you click the mouse.
void mousePressed() {
  for (int i = 0; i < 3; i++) {
    float x = 50 + i * 180;
    // Was the click inside this button?
    if (mouseX > x && mouseX < x + 140 && mouseY > 340 && mouseY < 400) {
      if (choices[i].equals(colorNames[answer])) {
        message = "Correct! Click anywhere for the next one.";
        solved = true;
      } else {
        message = "Try again!";
      }
      return;
    }
  }
  // Clicked outside the buttons after a correct answer: next question.
  if (solved) {
    newQuestion();
  }
}

// Picks a new color and three answer choices.
void newQuestion() {
  answer = int(random(quizColors.length));
  message = "";
  solved = false;

  // Put the right answer in a random button.
  int rightButton = int(random(3));
  for (int i = 0; i < 3; i++) {
    if (i == rightButton) {
      choices[i] = colorNames[answer];
    } else {
      // Keep picking a random name until it's a wrong one we haven't used yet.
      String wrong = colorNames[int(random(colorNames.length))];
      while (wrong.equals(colorNames[answer]) || alreadyUsed(wrong, i)) {
        wrong = colorNames[int(random(colorNames.length))];
      }
      choices[i] = wrong;
    }
  }
}

// Checks whether a name is already on one of the earlier buttons.
boolean alreadyUsed(String name, int upTo) {
  for (int k = 0; k < upTo; k++) {
    if (name.equals(choices[k])) {
      return true;
    }
  }
  return false;
}
