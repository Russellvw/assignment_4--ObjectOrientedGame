class SoccerBall {
  
  PVector velocity;
  PVector pos = new PVector(0, 0);
  SoccerBall(PVector ballPosition){ 
    pos.add(ballPosition);
    
  
  
    
  }
  
  void drawBall(){
    fill(255);
    ellipse(pos.x, pos.y, 40, 40);
  }
  float getBallXPos(){
    return pos.x;
  }
  float getBallYPos(){
    return pos.y;
  }
  
    
}
