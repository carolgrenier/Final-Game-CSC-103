class Ingredient {
  int x, y, speed;
  String name;
 
  Ingredient() {
    reset();
  }

  void reset() {
    x = int(random(20, width - 20));
    y = 0;
    speed = int(random(3, 7));
    name = names[int(random(names.length))];
  }

  void move() {
    y += speed;
    if (y > height) {
      reset();
    }
  }

  void render() {
    fill(255);
    circle(x, y, 40);
    fill(0);
    textAlign(CENTER);
    text(name, x, y + 4);
    textAlign(LEFT);
  }

  boolean hit(Player p) {
    return x > p.x && x < p.x + p.w    
        && y + 20 > p.y ;
  }
}
