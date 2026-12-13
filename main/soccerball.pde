class SoccerBall {
  
 
  
  PVector velocity;
  
  PVector pos = new PVector();
  PVector defaultPos = new PVector();
  float opacity;
  
  SoccerBall(PVector currentBallPosition, PVector defaultBallPosition, float ballOpacity){ 
    pos.set(currentBallPosition);
    defaultPos.set(defaultBallPosition);
    opacity = ballOpacity;
  
    
  }
  
  void drawBall(){
    noStroke();
    fill(255, opacity);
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
  void setDefaultPos(){ // return ball to default position
    pos.set(defaultPos);
  }
  void changeOpacity(float newOpacity){
    opacity = newOpacity;
  }
  
    
}
