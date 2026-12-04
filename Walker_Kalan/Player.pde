//Handles spaceship movement, acceleration, velocity, and displaying the spaceship.
class Player {
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  float radius = 10;
  float speed = 0.3;
  
  //Constructor
  Player(float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
  }
  
  //Update player movement
}
