//Handles spaceship movement, acceleration, velocity, and displaying the spaceship.
class Player {
  
  PVector position;
  PVector velocity;
  PVector acceleration;

  float radius = 15;
  float speed = 0.3;

  //Constructor
  Player(float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
  }

  //Update player
  void update() {
    acceleration.set(0, 0);

    //Movement controls
    if (up) {
      acceleration.y = -speed;
    }

    if (down) {
      acceleration.y = speed;
    }
    if (left) {
      acceleration.x = -speed;
    }
    if (right) {
      acceleration.x = speed;
    }

    //Update velocity and position
    velocity.add(acceleration);
    
    //Limit maximum speed
    velocity.limit(5);

    position.add(velocity);

    //Adding friction (spaceship slows when movement keys are released)
    velocity.mult(0.90);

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
