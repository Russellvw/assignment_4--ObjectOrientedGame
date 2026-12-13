class ScoreCards{
  PImage[] image;
  PVector pos = new PVector(); 
  float opacity = 0;
  int varient = 0; //defaults to 0
  PVector size;
  ScoreCards(PImage[] img, PVector location, PVector wAndh){
  image = img;
  pos.set(location);
  size = wAndh;
  
  }
  void setVarient(int newVarient){
    varient = newVarient;
  }
  void setOpacity(int newAlpha){
    opacity = newAlpha;
  }
  void setWidthAndHeight(float w, float h){
    size.set(w, h);
  }
  void displayCard(){
    imageMode(CENTER); 
    tint(255, opacity);
    image(image[varient], pos.x, pos.y, size.x,size.y);
    tint(255, 255);
  
  }

}
