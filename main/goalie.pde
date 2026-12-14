class Goalie {
  PVector pos = new PVector();
  PVector randPos = new PVector(); // on miss
  PVector velocity = new PVector(0, 0); // speed of movement
  PVector target = new PVector();
  PVector speed = new PVector(12, 0);

  PImage[] goalie;
  int varient;
  int gHeight;
  int gWidth;
  int baseXPos = 380;
  int baseYPos = 150;


  boolean isJumping;
  boolean moving;
  // animation stuff
  int[][] moveSequences = {
    {0}, // idle (0)
    {1, 2, 3, 4}, // hight left (1)
    {1, 2, 3, 5}, // low left (2)
    {6, 7, 8, 9}, // high right (3)
    {6, 7, 8, 10}  // low right (4)
  };
  int moveType = 0; // see above far right numbers


  int currentStep;
  int timer; // timer for animations
  int delay = 4; // only ever 4 draw frames
  int steps;
  // class heading (keep loosin this)
  Goalie(PVector goaliePos, PImage[] img, int goalieWidth, int goalieHeight) {
    goalie = img;
    pos.set(goaliePos);


    varient = 0; //set default to idle
    gWidth = goalieWidth;
    gHeight = goalieHeight;
  }


  void setVarient(int chosen) {
    moveType = chosen;
    currentStep = 0;
    timer = 0;

    if (chosen == 0) { // idle
      moving = false;
      varient = 0;
    } else {  // not idle
      moving = true;
      varient = moveSequences[moveType][0];
    }
    if (chosen == 2 || chosen == 4) { // lowers sprite for diving
      target.y += 50;
    }
  }




 
  void moveGoalie(float x, float y) {
    target.set(x, y);
    isJumping = true;
  }

  void updateGoalie() {
    if (moving) {
      timer++;
      if (timer >= delay) { 
        timer = 0;  //reset Timer
        if (currentStep < moveSequences[moveType].length - 1) {
          currentStep++;
          varient = moveSequences[moveType][currentStep];
        } else {
          moving = false;
        }
      }
    }

    if (isJumping) {
      steps = 0;
      int maxSteps = 8;
      float stepSpeed = speed.x / maxSteps;

      float distance = dist(pos.x, pos.y, target.x, target.y);

      while (distance > 1 && steps < maxSteps) {
        velocity.set(((target.x - pos.x)/distance)*stepSpeed, ((target.y - pos.y)/distance)*stepSpeed);
        pos.add(velocity);
        distance = dist(pos.x, pos.y, target.x, target.y);
        steps++;
      }
      if (distance <= stepSpeed){
        pos.set(target);
        velocity.set(0, 0);
      }
    }
  }
  boolean goalSaved() {
    float gen = random(0, 0);
    if (int(gen) == 0) { // saved if gen is 1
      return true;  // returns true if saved
    } else {
      return false; // returns false if not saved
    }
  }
  //on goalie missing the ball jump in random direction
  void diveRandom(float left, float right, float top, float bottom, PVector ballTarget) {
    float minDistance = 160;
    randPos.set(random(left + 60, right - 60), random(top + 30, bottom - 30));

    int attempts = 0;
    while (dist(randPos.x, randPos.y, ballTarget.x, ballTarget.y) < minDistance && attempts < 50) {
      randPos.set(random(left + 60, right - 60), random(top + 30, bottom - 30));
      attempts++;
    }

    moveGoalie(randPos.x, randPos.y);

    if (randPos.x < width / 2) { // left side
      if (randPos.y < (top + bottom) / 2) { // left bottom
        goalieWidth = 120;
        goalieHeight = 120;
        setVarient(1);
      } else { // left top
        goalieWidth = 120;
        goalieHeight = 80;
        setVarient(2);
      }
    } else { //right side
      if (randPos.y < (top + bottom) / 2) { // right bottom
        goalieWidth = 120;
        goalieHeight = 120;
        setVarient(3);
      } else { // right top
        goalieWidth = 120;
        goalieHeight = 80;
        setVarient(4);
      }
    }
  }


  void resetGoalie() {
    pos.set(baseXPos, baseYPos);
    target.set(baseXPos, baseYPos);
    velocity.set(0, 0);
    isJumping = false;
    moving = false;
    moveType = 0;
    currentStep = 0;
    timer = 0;
    varient = 0;
    goalieWidth = 60;
    goalieHeight = 120;
  }
  void drawGoalie() {
    image(goalie[varient], pos.x, pos.y, goalieWidth, goalieHeight);
  }
}
