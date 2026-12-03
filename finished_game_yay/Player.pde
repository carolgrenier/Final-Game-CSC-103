class Player {

  int x;
  int y;
  int w;
  int h;

  boolean isMovingLeft;
  boolean isMovingRight;

  int speed;

  Player(int startingX, int startingY, int startingW, int startingH) {
    x = startingX;
    y = startingY;
    w = startingW;
    h = startingH;

    isMovingLeft = false;
    isMovingRight = false;

    speed = 10;
  }

  void render() {
    if(isMovingLeft){
    player.moveing(x,y,w,h);
    } 
    else if(isMovingRight){
    player.moveing(x,y,w,h);
    }
    
    else {
    player.still(x,y,w,h);
    }
  }
void drawStack(){

rectMode(CENTER);
for(int i=0; i<stackCount;i++){

int stackX=x+w/2;
int stackY=y+40-i*20;
if(stack[i].equals("bun")){

fill(222,170,90);


}
if(stack[i].equals("meat")){

fill(#714B05);


}
if(stack[i].equals("chese")){

fill(#F0E922);
}
if(stack[i].equals("pickles")){

fill(0,200,0);
}
if(stack[i].equals("lettuce")){

fill(0,200,50);
}
if(stack[i].equals("sock")){

fill(255);
}
rect(stackX,stackY,40,20);


}
rectMode(CORNER);

}



  void move() {
    if (isMovingLeft) {
      x = x - speed;
    }
    if (isMovingRight) {
      x = x + speed;
    }

    if (x < 0) {
      x = 0;
    }
    if (x > width - w) {
      x = width - w;
    }
  }
}
