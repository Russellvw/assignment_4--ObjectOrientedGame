class SoccerBall {
  
  //vectors
  
  PVector velocity;
  //only work if set here for some reason
  PVector pos = new PVector();
  PVector defaultPos = new PVector();
  
  SoccerBall(PVector currentBallPosition, PVector defaultBallPosition){ 
    pos.set(currentBallPosition);
    defaultPos.set(defaultBallPosition);
  
  
    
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
  void moveBall(float x, float y){
    pos.set(x, y);
    drawBall();
    //pos.set(newPos);
  }
  void setDefaultPos(){
    pos.set(defaultPos);
  }
    
}
