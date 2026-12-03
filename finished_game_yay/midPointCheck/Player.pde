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
    fill(255, 0, 0);
    rect(x, y, w, h);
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
