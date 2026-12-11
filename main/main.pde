
// variables for net 
float netWidth = 500;
float netHeight = 180; 
float netLeft = 150;
float netRight = 650;
float netTop= 20;
float netBottom = 200;
// var for ball
PVector ballPos;
PVector defaultBallPos;
boolean canShoot = true; // can the player shoot
int shotInterval = 60 * 2; // (frame rate * seconds) var to set ball to default
//classes 
SoccerNet net;
SoccerBall ball;

// Misc Variables
PVector mPos; // mouse Position vector

void setup(){
  size(800, 400);
  
  
  // vectors 
  PVector ballPos = new PVector(400, 300); 
  PVector defaultBallPos = new PVector(400, 300);
  
  //init classes
  net = new SoccerNet(netLeft, netRight, netTop, netBottom, netWidth, netHeight);
  ball = new SoccerBall(ballPos, defaultBallPos);


}
void draw(){
  background(#A5F5FF); // sky colour
  fill(#5AAF5B);
  noStroke();
  rect(0, 200, 800, 400); //grass
  
  
  // draw the net;
  net.drawNet();
  // draw the ball;
  ball.drawBall();
  
  //set ball pos back to og after shot
  if (!canShoot){
     if (frameCount % shotInterval == 0){
       ball.setDefaultPos();
       canShoot = true;
       }
     }
  }
}
void mousePressed(){
  // checks if player can shoot
  if (canShoot){
    ball.moveBall(mouseX, mouseY); //move ball location to mouse location
    
    canShoot = false; // stop shooting
    //check if mouse is within net range 
    if (mouseX > netLeft+2 && mouseX < netRight+2 && mouseY > netTop+2 && mouseY < netBottom-2 && canShoot == true){
       println("Goal");
     
    } else {
       println("missed"); // player misses the net
    }
  }
}
