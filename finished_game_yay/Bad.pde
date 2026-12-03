class Bad {


  int x;
  int y;
  int d;
  color c ;
  int ySpeed;
  int startingYS;

  Bad(int X, int Y, int D, int startingYS, color C) {

    x=X;
    y=Y;
    d=D;
    c=C;

    ySpeed=startingYS;
  }

  void render() {
    fill(c);
    circle(x, y, d);
    
  }
  
  
  void checkHit(Player p){
  
  if (x > p.x) {
    if(x<p.x+p.w){
    if(y+d/2>p.y){
    if(y-d/2<p.y+p.h){
  success=success-10;
    }
    }
    }
  }
  }

  void move() {
    y+=ySpeed;
  }
}
