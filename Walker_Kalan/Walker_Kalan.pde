//Here's my project ;3

// Game states
int START = 0;
int PLAY = 1;
int GAMEOVER = 2;
int VICTORY = 3;

int gameState = START;

//Game Objects - the O in OOP (lol)
Player player;
ArrayList<Asteroid> asteroids = new ArrayList<Asteroid>();

//Game timer
int startTime;
int survivalTime = 30;
int lastSpawnTime;
int spawnInterval = 1000;

//Keyboard control global variables 
//(since both the main sketch and Player use them)
boolean up = false;
boolean down = false;
boolean left = false;
boolean right = false;

//Background will be solid black in an effort to mimic the Asteroids arcade game
void setup() {
  size(800, 600);

  player = new Player(width/2, height/2);
}

void draw() {
  background(0);

  if (gameState == START) {
    startScreen();
  } else if (gameState == PLAY) {
    playGame();
  } else if (gameState == GAMEOVER) {
    gameOverScreen();
  } else if (gameState == VICTORY) {
    victoryScreen();
  }
}

//Start screen
void startScreen() {

  //Decorative spaceship
  drawSpaceship(width/2, 230);

  fill(255);
  textAlign(CENTER);
  textSize(22);

  //Text call 1
  text("ASTEROID ESCAPE\n\n"
    + "Survive the asteroid field!\n\n"
    + " W / A / S / D or ARROW KEYS: MOVE\n"
    + "SPACE or PLAYER BUTTON: START GAME\n\n"
    + "SURVIVE FOR 30 SECONDS TO WIN",
    width/2, 330);
}

// Start game
void startGame() {

  player = new Player(width/2, height/2);

  asteroids.clear();

  startTime = millis();
  lastSpawnTime = millis();

  gameState = PLAY;
}

//Main gameplay
void playGame() {

  //Update and display player model/spaceship
  player.update();
  player.display();


  //Spawn asteroids
  if (millis() - lastSpawnTime >= spawnInterval) {

    asteroids.add(new Asteroid());

    lastSpawnTime = millis();
  }

  //Update and display asteroids
  for (int i = asteroids.size()-1; i >= 0; i--) {

    Asteroid a = asteroids.get(i);

    a.update();
    a.display();

    //Collision detection, makes sure game state switch happens if
    //the player hits an asteroid.
    float distance = PVector.dist(player.position, a.position);

    if (distance < player.radius + a.radius) {

      gameState = GAMEOVER;
    }

    //Remove asteroids when they are off the screen
    if (a.isOffScreen()) {

      asteroids.remove(i);
    }
  }

  //Check survival time (for the win condition)
  if (millis() - startTime >= survivalTime * 1000) {

    gameState = VICTORY;
  }

  //Graphical timer
  float timePassed = (millis() - startTime) / 1000.0;

  float progress = timePassed / survivalTime;

  fill(0);
  stroke(255);
  rect(200, 25, 400, 12);

  fill(255);
  rect(200, 25, 400 * progress, 12);
}


//GAME OVER screen
void gameOverScreen() {

  background(0);

  //Draw destroyed spaceship
  pushMatrix();
  translate(width/2, height/2);
  rotate(PI/4);

  fill(0);
  stroke(255);
  triangle(0, -35, -25, 25, 25, 25);

  popMatrix();

  //Red indicator
  noStroke();
  fill(255, 40, 40);
  ellipse(width/2, 170, 25, 25);

  endScreenText();
}

//VICTORY screen (should display a stick figure next to the spaceship)
void victoryScreen() {
  background(0);

  //Draw ground
  stroke(255);
  strokeWeight(2);
  line(0, 480, width, 480);

  //Draw stick figure
  drawStickFigure(350, 400);

  // Draw spaceship
  drawSpaceship(450, 450);

  // Green victory indicator
  noStroke();
  fill(0, 255, 100);
  ellipse(width/2, 150, 25, 25);

  endScreenText();
}

//Shared END SCREEN text
void endScreenText() {

  fill(255);
  textAlign(CENTER);
  textSize(22);

  // Text call 2
  if (gameState == GAMEOVER) {
    text("GAME OVER\n\nPRESS R or a PLAYER BUTTON TO TRY AGAIN",
      width/2, 250);
  }
  
  else {
    text("MISSION SUCCESSFUL!\n\nPRESS R or a PLAYER BUTTON TO PLAY AGAIN", 
    width/2, 250);
  }
}

//Draw the Spaceship
void drawSpaceship(float x, float y) {
  
  fill(0);
  stroke(255);
  strokeWeight(2);
  
  triangle(x, y-65, x-45, y+65, x+45, y+65);
}

//Draw the Stick figure
void drawStickFigure(float x, float y) {
  
  stroke(255);
  strokeWeight(3);
  noFill();
  
  //Head
  ellipse(x, y, 20, 20);
  
  //Body
  line(x, y+10, x, y+45);
  
  //Arms
  line(x, y+20, x-15, y+35);
  line(x, y+20, x+15, y+35);
  
  //Legs
  line(x, y+45, x-12, y+65);
  line(x, y+45, x+12, y+65);
}

//Keyboard inputs
void keyPressed() {
  
  if (key == 'w' || key == 'W' || keyCode == UP) {
    up = true;
  }
  
  if (key == 's' || key == 'S' || keyCode == DOWN) {
    down = true;
  }
  
  if (key == 'a' || key == 'A' || keyCode == LEFT) {
    left = true;
  }
  
  if (key == 'd' || key == 'D' || keyCode == RIGHT) {
    right = true;
  }
  
  //Start game condition
  if (key == ' ' || key == '1' || key == '2' && gameState == START) {
    startGame();
  }
  
  //Game reset condition
  if ((key == 'r' || key == 'R' || key == '1' || key == '2') &&
  (gameState == GAMEOVER || gameState == VICTORY)) {
    
    startGame();
  }
}


//Release keyboard input
void keyReleased() {
  if (key == 'w' || key == 'W' || keyCode == UP) {
    up = false;
  }
  
  if (key == 's' || key == 'S' || keyCode == DOWN) {
    down = false;
  }
  
  if (key == 'a' || key == 'A' || keyCode == LEFT) {
    left = false;
  }
  
  if (key == 'd' || key == 'D' || keyCode == RIGHT) {
    right = false;
  }
}
