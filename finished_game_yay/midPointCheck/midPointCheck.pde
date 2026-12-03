Player p1;
Ingredient a, b, c;

String[] names = {"bun", "patty", "cheese", "pickles"};

void setup() {
  size(600, 600);
  p1 = new Player(width/2, height-55, 50, 50);
  a = new Ingredient();
  b = new Ingredient();
  c = new Ingredient();
}

void draw() {
  background(42);

  p1.move();
  p1.render();

  update(a);
  update(b);
  update(c);
}

void update(Ingredient ing) {
  ing.move();
  ing.render();

  if (ing.hit(p1)) {
    println("caught " + ing.name);
    ing.reset();
  }
}

void keyPressed() {
  if (key == 'a') p1.isMovingLeft = true;
  if (key == 's') p1.isMovingRight = true;
}

void keyReleased() {
  if (key == 'a') p1.isMovingLeft = false;
  if (key == 's') p1.isMovingRight = false;
}
