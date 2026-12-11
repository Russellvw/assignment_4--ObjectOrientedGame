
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

//var for goalie
PVector goaliePos;
PImage[] goalieVarients;

//classes 

SoccerNet net;
SoccerBall ball;
Goalie goalie;

// Misc Variables
PVector mPos; // mouse Position vector

void setup(){
  size(800, 400);
  
  
  // vectors 
  PVector ballPos = new PVector(400, 300); 
  PVector defaultBallPos = new PVector(400, 300);
  PVector goaliePos = new PVector(400, 200);
  
  goalieVarients = new PImage[4];
  /*  
           goalie image key
           
    goalie Idle       -> 0
    goalie high left  -> 1
    goalie low left   -> 2
    goalie high right -> 3
    goalie low right  -> 4 
 
  */
  
  //load each varient
  for (int i = 0; i < goalieVarients.length; i++){
    goalieVarients[i] = loadImage("goalie" + i + ".png");
  }
  
  
  
  
  //init classes
  net = new SoccerNet(netLeft, netRight, netTop, netBottom, netWidth, netHeight);
  ball = new SoccerBall(ballPos, defaultBallPos);
  goalie = new Goalie(goaliePos);
  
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
  // draw goalie
  
  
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
