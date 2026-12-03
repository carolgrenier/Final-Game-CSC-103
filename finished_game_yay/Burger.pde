class Burger {


  int x;
  int y;
  int d;
  color c ;
  int ySpeed;
  int startingYS;

  Burger(int X, int Y, int D, int startingYS, color C) {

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

  void move() {
    y+=ySpeed;
  }
}
