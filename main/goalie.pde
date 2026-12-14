class Goalie {
  PVector pos = new PVector();
  PVector randPos = new PVector();

  boolean saving;
  PImage[] goalie;
  int varient;
  int gHeight;
  int gWidth;
  int baseXPos = 380;
  int baseYPos = 150;
  // class heading (keep loosin this)
  Goalie(PVector goaliePos, PImage[] img, int goalieWidth, int goalieHeight) {
    goalie = img;
    pos.set(goaliePos);


    varient = 0; //set default to idle
    gWidth = goalieWidth;
    gHeight = goalieHeight;
  }
<<<<<<< HEAD
  void setVarient(int chosen) {

    varient = chosen;
    if (chosen == 2 || chosen == 4) { // lowers goalie sprite
      pos.y += 50;
    } else {
=======
  void setVarient(int chosen){
     
     varient = chosen;
     if (chosen == 2 || chosen == 4){ // lowers goalie sprite
       pos.y += 50;
     }
     else {
       
     }
  }
  void moveGoalie(float posX, float posY){
     pos.set(posX, posY); 
  }
  
  
  boolean goalSaved(){
    float gen = random(0, 2);
    if (int(gen) == 0){ // saved if gen is 1
       return true;  // returns true if saved
    } else { 
       return false; // returns false if not saved
>>>>>>> ball-Animations
    }
  }
  void moveGoalie(float posX, float posY) {
    pos.set(posX, posY);
  }


  boolean goalSaved() {
    float gen = random(0, 3);
    if (int(gen) == 0) { // saved if gen is 1
      return true;  // returns true if saved
    } else {
      return false; // returns false if not saved
    }
  }
  //on goalie missing the ball jump in random direction
  void diveRandom(float left, float right, float top, float bottom, PVector ballPos) {
    
    float minDistance = 140; // min distance goalie can be to the ball on miss
    
    float randX = random(left+60, right-60);   
    float randY = random(top + 30, bottom - 30);
    //keep picking new random num n
    int attempts = 0;
    while (dist(randPos.x, randPos.y, ballPos.x, ballPos.y) < minDistance && attempts <20){
      randPos.set(random(left+60, right-60), random(top + 30, bottom - 30));
      attempts++;
    }
    randPos.set(randX, randY);
      //change sprite
      if (randPos.x < width/2) { // left side
      if (randPos.y <(top+bottom)/2) { //bottom
        setVarient(1);
        goalieWidth = 120;
        goalieHeight = 120;
      } else {
        setVarient(2);
        goalieWidth = 120;
        goalieHeight = 80;
      }
    } else {
      if (randPos.y < (top + bottom)/2) {
        setVarient(3);
        goalieWidth = 120;
        goalieHeight = 120;
      } else {
        setVarient(4);
        goalieWidth = 120;
        goalieHeight = 80;
      }
    }
    moveGoalie(randPos.x, randPos.y);
  }

  void resetGoalie() {
    pos.x = 380;
    pos.y = 150;
    gWidth = 60;
    gHeight = 120;
  }
  void drawGoalie() {
    image(goalie[varient], pos.x, pos.y, goalieWidth, goalieHeight);
  }
}
