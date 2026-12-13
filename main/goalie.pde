class Goalie {
  PVector pos = new PVector();
  boolean saving;
  PImage[] goalie;
  int varient; 
  int gHeight; 
  int gWidth;
  int baseXPos = 380;
  int baseYPos = 150;
  // class heading (keep loosin this)
  Goalie(PVector goaliePos, PImage[] img, int goalieWidth, int goalieHeight){
    goalie = img;
    pos.set(goaliePos);
    
    varient = 0; //set default to idle 
    gWidth = goalieWidth;
    gHeight = goalieHeight;
    
  }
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
    float gen = random(0, 3);
    if (int(gen) == 0){ // saved if gen is 1
       return true;  // returns true if saved
    } else { 
       return false; // returns false if not saved
    }
    
  }
  
  
  void resetGoalie(){
    pos.x = 380;
    pos.y = 150;
    gWidth = 60; 
    gHeight = 120;
  }
  void drawGoalie() {
    image(goalie[varient], pos.x, pos.y, goalieWidth, goalieHeight);
  }
}
