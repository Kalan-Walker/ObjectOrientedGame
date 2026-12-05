class Asteroid {
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  PVector target;

  float radius;

  // Constructor
  Asteroid() {

    //Randomly selects a screen edge
    int screenedge = int(random(4));

    if (screenedge == 0) {
      position = new PVector(random(width), 0);
    } else if (screenedge == 1) {
      position = new PVector(width, random(height));
    } else if (screenedge == 2) {
      position = new PVector(random(width), height);
    } else {
      position = new PVector(0, random(height));
    }

    //Move asteroids towards the center of the screen (target)
    PVector target = new PVector(width/2, height/2);
    
    //Starting velocity
    velocity = PVector.sub(target, position);
    velocity.normalize();
    velocity.mult(random(1, 3));
    
    //asteroid acceleration
    acceleration = new PVector(0, 0);
    
    //random asteroid size
    radius = random(15, 30);
  }

  //Update asteroid
  void update() {
    
    //accelerate slightly toward the centre
    
    acceleration = PVector.sub(target, position);
    
    acceleration.normalize();
    acceleration.mult(0.006);
    
    velocity.add(acceleration);
    position.add(velocity);
  }

  //Display asteroid
  //Making the asteroids black with white outline, much like the ship and background
  void display() {
    fill(0);
    stroke(255);

    ellipse(position.x, position.y, radius*2, radius*2);
  }

  //Check if asteroid is outside screen
  boolean isOffScreen() {

    return position.x < -radius ||
      position.x > width+radius ||
      position.y < -radius ||
      position.y > height+radius;
  }
}
