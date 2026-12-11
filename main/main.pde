
// variables for net 
float netWidth = 500;
float netHeight = 180; 
float netLeft = 150;
float netRight = 650;
float netTop= 20;
float netBottom = 200;
// var for ball
PVector ballPos;


//classes 
SoccerNet net;
SoccerBall ball;


void setup(){
  size(800, 400);
  
  
  // vectors 
  PVector ballPos = new PVector(400, 300); 
  
  //init classes
  net = new SoccerNet(netLeft, netRight, netTop, netBottom, netWidth, netHeight);
  ball = new SoccerBall(ballPos);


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
  
  
}
