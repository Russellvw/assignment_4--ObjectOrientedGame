// player score
int score = 0;
boolean gameOver = false;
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
float rdnmVarient;
PVector goaliePos = new PVector(380, 100);
PImage[] goalieVarients;
int goalieWidth = 60; // 
int goalieHeight = 120;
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
 
  
  goalieVarients = new PImage[5];
  /*  
           goalie image key
          animation   |   # | 
    -------------------------
    goalie Idle       |  0  |  
    goalie high left  |  1  |
    goalie low left   |  2  |
    goalie high right |  3  |
    goalie low right  |  4  |
 
  */
  
  //load each varient
  for (int i = 0; i < goalieVarients.length; i++){
    goalieVarients[i] = loadImage("goalie" + i + ".png");
  }
  
  
  
  
  //init classes
  net = new SoccerNet(netLeft, netRight, netTop, netBottom, netWidth, netHeight);
  ball = new SoccerBall(ballPos, defaultBallPos);
  goalie = new Goalie(goaliePos, goalieVarients, goalieWidth, goalieHeight);
  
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
  goalie.drawGoalie();
  
  //set ball and goalie pos/size back to og after shot
  if (!canShoot){
     if (frameCount % shotInterval == 0){
       ball.setDefaultPos();
       goalie.resetGoalie();
       goalie.setVarient(0);
       goalieHeight = 120;
       goalieWidth = 60;
       canShoot = true;
       }
     }
  }

void mousePressed(){
  // checks if player can shoot
  if (canShoot && !gameOver){
    
    ball.moveBall(mouseX, mouseY); //move ball location to mouse location
    canShoot = false; // stop shooting
    
    //check if mouse is within net range 
    if (mouseX > netLeft+2 && mouseX < netRight+2 && mouseY > netTop+2 && mouseY < netBottom-2){
       if (goalie.goalSaved()){ // did goalie save the ball
         if (mouseX < width/2){ // left 
           if (mouseY < netHeight/2){ // top left
               goalieWidth = 120; // set new width
               goalieHeight = 120; // set new heigh
               goalie.setVarient(1); //set to top varient
               goalie.moveGoalie(mouseX, mouseY-30);               
           } else {
               goalie.setVarient(2); // bottom left
               goalieWidth = 120; // new width 
               goalieHeight = 80; // new height 
               goalie.moveGoalie(mouseX, mouseY-40);
             }
           } else { // right side
             if (mouseY < netHeight/2) {
               goalieWidth = 120; // set new width
               goalieHeight = 120; // set new heigh
               goalie.setVarient(3); //set to top right varient
               goalie.moveGoalie(mouseX-120, mouseY-30);      
             } else {
               goalie.setVarient(4); // bottom right
               goalieWidth = 120; // new width 
               goalieHeight = 80; // new height 
               goalie.moveGoalie(mouseX- 120, mouseY-40);
             }
           }
             
           println("saved");
         } else { // goal is scored
             rdnmVarient = random(1, 4);
             goalie.setVarient(int(rdnmVarient));
             if (rdnmVarient == 1){ //goalie to varient 1
               goalieWidth = 120;
               goalieHeight = 120; 
               
               goalie.moveGoalie(random(160, 640), random(200, 30)-30); // move goalie randomly
             }
             if (rdnmVarient == 2){
               goalie.moveGoalie(random(160, 640), random(200, 30)-40);
               goalieWidth = 120; 
               goalieHeight = 80; 
               
             }
            
           println("goal");
         }
        
       
       
         
       }
     
    } else {
       println("missed"); // player misses the net
    }
  }
