class SoccerBall {
  
 
  
  PVector velocity = new PVector(0, 0); 
  
 
  PVector pos = new PVector();
  PVector defaultPos = new PVector();
  float opacity;
  PVector target;
  boolean moves = false;
  SoccerBall(PVector currentBallPosition, PVector defaultBallPosition, float ballOpacity){ 
    pos.set(currentBallPosition);
    defaultPos.set(defaultBallPosition);
    opacity = ballOpacity;
    target = pos;
    
  }
  
  void drawBall(){
    noStroke();
    fill(255, opacity);
    ellipse(pos.x, pos.y, 40, 40);
  }
  PVector getBallPos(){
    return pos;
  }
  void setMovement(boolean movement){
    moves = movement;
  }
  void reset(){
    pos.set(defaultPos);
    target.set(defaultPos);
    velocity.set(0,0);
  }
  // returns if the ball is at the location of the target and sets the target location
  void moveBall(PVector targetLocation){ 
    if (moves){
      target = targetLocation;
      float speed = 10; // speed of movement
      int steps = 0; // tracks movement
      int maxSteps = 8; // max moves 
      float stepSpeed = speed/maxSteps; 
      
      float distance = dist(pos.x, pos.y, target.x, target.y);
      
      while(distance > 1.0 && steps < maxSteps){
        
        velocity.set(((target.x - pos.x)/distance)*stepSpeed, ((target.y-pos.y) /distance) * stepSpeed);
        pos.add(velocity);
        
        distance = dist(pos.x, pos.y, target.x, target.y); // recheck distance
        
        steps++;
      }
      if (distance <= stepSpeed){ // lower speed
        pos.set(target);
        velocity.set(0, 0);
      }
      
    }
    
  }
  
  
  
  void setDefaultPos(){ // return ball to default position
    pos.set(defaultPos);
  }
  void changeOpacity(float newOpacity){
    opacity = newOpacity;
  }
  
    
}
