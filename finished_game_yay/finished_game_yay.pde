import processing.sound.*;

PImage startBackground;
PImage backgroundImage;
Player p1;
Ingredient a, b, c;
SoundFile catchSound;
SoundFile backgroundMusic;
String[] names = {"bun", "meat", "chese", "pickles","sock", "lettuce"};
Animation player;
Animation pickles;
Animation bun;
Animation chese;
Animation meat;
Animation sock;
Animation lettuce;
Animation playerDance;

String[] topBun = {"bun"};
String[] bottomBun = {"bun"};

int randAmt = int(random(1,7));

String[] ingredients = new String[randAmt];//{"bun", "meat", "bun"};
String[] goal = {};
int goalIndex = 0;

int gameState = 0;

int success=100;
String[] stack=new String[20];
int stackCount=0;



void setup() {
  size(600, 600);
  pixelDensity(1);
  
  for (int index=0; index<ingredients.length; index++){
    Ingredient randIngredient = new Ingredient();
    
    while (randIngredient.name == "sock" || randIngredient.name == "bun"){
      randIngredient = new Ingredient();
    }
    
    // get the random ingredient's name and put it in the array
    ingredients[index] = randIngredient.name;
  }
  
  goal = concat(concat(concat(goal, bottomBun), ingredients), topBun);
backgroundImage = loadImage("background0.png");
backgroundImage.resize(width, height);

startBackground = loadImage("startScreen0.png");
  
  p1 = new Player(width/2, height-180, 150, 200);
  a = new Ingredient();
  b = new Ingredient();
  c = new Ingredient();
  
  player=new Animation("player",2,5);
  pickles=new Animation("pickles",6,8);
  bun=new Animation("bun",3,5);
  chese=new Animation("chese",4,8);
  meat=new Animation("meat",3,5);
  sock=new Animation("sock",4,5);
  lettuce=new Animation("lettuce",4,8);
 playerDance = new Animation("playerDance", 5, 8);
  
  catchSound=new SoundFile (this, "whoop.wav");
  backgroundMusic = new SoundFile(this, "Song.mp3");
backgroundMusic.loop();

}

void draw() {
  if (gameState == 0) {
    startScreen();
  }

  else if (gameState == 1) {
    playGame();
  }

  else if (gameState == 2) {
    winScreen();
  }
}

void startScreen() {
   image(startBackground, 0, 0, width, height);

  fill(255);
  textAlign(CENTER);

  textSize(80);
  text("BURGER TOWER", width/2, 200);

  textSize(40);
  text("Catch the ingredients!", width/2, 300);

  textSize(40);
  text("Press SPACE to start", width/2, 470);

  textAlign(LEFT);
}

void playGame() {
 background(backgroundImage);
fill(0);
textSize(20);
text("Burger success"+success+"%",50,20);
text("You need " + join(goal, ", "), 50,40);
  p1.move();
  p1.render();
  
  p1.drawStack();

  update(a);
  update(b);
  update(c);
}


void winScreen() {
  background(#58E0A4);
  playerDance.moveing(130, 490, 300, 300);
  
  fill(255);
  textAlign(CENTER);

  textSize(50);
  text("YOU WIN!", width/2, 200);

  textSize(25);
  text("You made the burger!", width/2, 280);

  textSize(20);
  text("Press SPACE to play again", width/2, 400);

  textAlign(LEFT);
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
  
    if (gameState == 0 && key == ' ') {
    gameState = 1;
  }
  if (gameState == 1) {
    
  if (key == 'a') p1.isMovingLeft = true;
  if (key == 's') p1.isMovingRight = true;
}
if (gameState == 2 && key == ' ') {
    goalIndex = 0;

    a.reset();
    b.reset();
    c.reset();

    gameState = 1;
    
    goalIndex = 0;
    
    stack=new String[20];
    stackCount=0;
    
  }
}

void keyReleased() {
  if (key == 'a') p1.isMovingLeft = false;
  if (key == 's') p1.isMovingRight = false;
}
