class Goalie {
  PVector pos = new PVector();
  boolean saving;
  

  
  
  // class heading (keep loosin this)
  goalie(PVector goaliePos){
    
  
    
    
    pos.set(goaliePos);
  }
  void drawGoalieIdle(PImage img){
      
      
  }
  void moveGoalieToSave(PVector goaliePos, String goalieDirection, float ballYPosition){
    if (goalieWidth == "Left"){
       
       pos.set(goaliePos);
    }
  }
}
