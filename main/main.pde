import SoccerNet;
// variables for net 
float netWidth = 500;
float netHeight = 180; 
float netLeft = 150;
float netRight = 650;
float netTop= 20;
float netBottom = 200;

SoccerNet net;
void setup(){
  size(800, 400);
  net = new SoccerNet(netLeft, netRight, netTop, netBottom, netWidth, netHeight);
}
void draw(){
  background(#A5F5FF); // sky colour
  fill(#5AAF5B);
  noStroke();
  rect(0, 200, 800, 400); //grass

}
