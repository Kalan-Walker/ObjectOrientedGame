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

  //Update player movement (WASD/Arrow controls)
  void update() {
    acceleration.set(0, 0);
    if (keyPressed) {
      if (key == 'w' || keyCode == UP) {
        acceleration.y = -speed;
      }
      if (key == 's' || keyCode == DOWN) {
        acceleration.y = speed;
      }
      if (key == 'a' || keyCode == LEFT) {
        acceleration.x = -speed;
      }
      if (key == 'd' || keyCode == RIGHT) {
        acceleration.x = speed;
      }
    }

    velocity.add(acceleration);
    velocity.limit(5);

    position.add(velocity);

    //Keep player character (ship) inside screen
    if (position.x < radius) {
      position.x = radius;
    }

    if (position.x > width - radius) {
      position.x = width - radius;
    }

    if (position.y < radius) {
      position.y = radius;
    }

    if (position.y > height - radius) {
      position.y = height - radius;
    }
  }
  //Display spaceship (player model)
  void display() {
    triangle(
      position.x, position.y-radius,
      position.x-radius, position.y+radius,
      position.x+radius, position.y+radius);
  }
}
