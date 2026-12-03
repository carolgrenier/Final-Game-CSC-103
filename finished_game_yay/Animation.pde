class Animation{


PImage[] frames;

float speed;
Animation(String fileName,int count,float s){

  
  
  frames=new PImage[count];
  for(int i=0;i<count;i++){
  frames[i]=loadImage(fileName+i+".png");
  }
  
  speed=s;
}
  void moveing(int x,int y, int w, int h){
    image(frames[int (frameCount/speed) % frames.length], x,y,w,h); 
  
  }
 void still(int x,int y, int w, int h){
    image(frames[0], x,y,w,h); 

}
}
