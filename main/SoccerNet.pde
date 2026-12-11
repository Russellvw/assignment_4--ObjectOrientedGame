class SoccerNet {
   float netLeft;
   float netRight;
   float netTop;
   float netBottom;
   float netWidth;
   float netHeight;
   
   SoccerNet(float left, float right, float top, float bottom, float nWidth, float nHeight) {
     netLeft = left;
     netRight = right;
     netTop = top;
     netBottom = bottom;
     netWidth = nWidth;
     netHeight = nHeight;
  }
  void drawNet(){
      //net
    stroke(255);
    strokeWeight(10);
    line(netLeft, netTop, netLeft, netBottom);
    line(netLeft, netTop, netRight, netTop);
    line(netRight, netTop, netRight, netBottom);
    //draw lines inside of net
    strokeWeight(1);
    // vert lines
    for (float i = 0; i < netWidth; i++){ 
       if (i%10 == 0){
        line(150+i, 200, 150+i, 20);  
       }
    }
    //horizontal lines
    for (float i = 0; i < netHeight; i++){
      if (i%10 == 0){
         line(150, 20+i, 650, 20+i); 
      }
    } 
  }
}
