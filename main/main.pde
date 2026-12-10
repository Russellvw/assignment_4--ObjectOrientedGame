void setup(){
  size(800, 400);

}
void draw(){
  background(#A5F5FF);
  fill(#5AAF5B);
  noStroke();
  rect(0, 200, 800, 400); //grass
  
  
  //net
  stroke(255);
  strokeWeight(10);
  line(150, 200, 150, 20);
  line(150, 20, 650, 20);
  line(650, 20, 650, 200);
  
  
}
